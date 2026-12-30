"""Check the reader edition, local cross-references and recorded source hashes."""
from pathlib import Path
import hashlib
import re
import os
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
CAND = ROOT / "candidate"
MANIFEST = CAND / "SHA256SUMS"
DOCS = [ROOT / "README.md", *sorted(CAND.rglob("*.md"))]


def require(predicate, message):
    if not predicate:
        raise ValueError(message)


def audit():
    recorded = {}
    for line in MANIFEST.read_text(encoding="utf-8").splitlines():
        sha, name = line.split("  ", 1)
        require(re.fullmatch("[0-9a-f]{64}", sha) and name not in recorded, line)
        recorded[name] = sha
    paths = [p for p in CAND.rglob("*") if p.is_file() and
             "__pycache__" not in p.parts and p != MANIFEST]
    names = {p.relative_to(ROOT).as_posix() for p in paths}
    require(set(recorded) == names, sorted(set(recorded) ^ names))
    for p in paths:
        require(not p.is_symlink(), p)
        b = p.read_bytes().replace(b"\r\n", b"\n")
        require(hashlib.sha256(b).hexdigest() == recorded[p.relative_to(ROOT).as_posix()], p)

    chapters = sorted(p.name.split("-", 1)[0] for p in (CAND / "book").glob("*-*.md"))
    require(chapters == [f"{i:02}" for i in range(1, 32)] + ["A", "B"], chapters)
    require(len(list((CAND / "lean").glob("*.lean"))) == 7, "Lean inventory")
    documents = {p.relative_to(ROOT).as_posix(): p.read_text(encoding="utf-8") for p in DOCS}
    graph = {}
    total = 0
    for name, text in documents.items():
        require(not re.search(r"\\[\[\]()]|(?:file|vscode)://", text), name)
        require(not re.search(r"(?i)(?:[a-z]:[\\/](?:users|codex|desktop)[\\/]|localhost:\d+)", text), name)
        require(not re.search(r"[\u3400-\u9fff]", text), name)
        graph[name] = set()
        # Display equations can contain expressions of the form [r,w](q).
        require(len(re.findall(r"(?m)^ *\x60{3}.*$", text)) % 2 == 0, name)
        clean = re.sub(r"(?ms)^ *\x60{3}.*?^ *\x60{3} *$", "", text)
        clean = re.sub(r"\$\x60[^\x60]*\x60\$", "", clean)
        for match in re.finditer(r"\]\(([^)\n]*)\)", clean):
            target = urlsplit(match[1])
            if target.scheme in ("http", "https"):
                require(target.hostname, match[1])
                continue
            require(not target.scheme and not target.netloc, match[1])
            dest = os.path.normpath(Path(name).parent / unquote(target.path)) if target.path else name
            path = Path(dest)
            require(not path.is_absolute() and ".." not in path.parts, match[1])
            dest = path.as_posix()
            require((ROOT / dest).is_file(), (name, dest))
            if dest.startswith("candidate/"):
                require(dest in names, (name, dest))
            if target.fragment and dest in documents:
                headings = re.findall(r"(?m)^#+ (.+)$", documents[dest])
                ids = {re.sub(r"[^\w -]", "", s.lower()).replace(" ", "-") for s in headings}
                require(unquote(target.fragment) in ids, match[1])
            if dest in documents:
                graph[name].add(dest)
            total += 1
    seen, todo = set(), ["README.md"]
    while todo:
        key = todo.pop()
        if key not in seen:
            seen.add(key)
            todo.extend(graph[key] - seen)
    require(seen == set(graph), sorted(set(graph) - seen))
    print(f"Verified {len(paths)} candidate files, {len(seen)} reachable documents, "
          f"{total} local links, 31 chapters and both appendices.")
    print("Checks cover files and local references only.")


if __name__ == "__main__":
    audit()
