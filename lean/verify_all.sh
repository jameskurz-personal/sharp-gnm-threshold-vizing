#!/usr/bin/env bash
# lean/verify_all.sh: 4-gate Lean 4.37.0 verification for DegSeqVizing.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"
export PATH="$HOME/.elan/bin:$PATH"

SKIP_BUILD=0
BUILD_ONLY=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    --skip-build) SKIP_BUILD=1 ;;
    --build-only) BUILD_ONLY=1 ;;
    --keep-build) ;;
    -h|--help)
      echo "Usage: ./lean/verify_all.sh [--skip-build | --build-only]"
      exit 0
      ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

echo "=== Gate 1: Static hygiene and module headers ==="
LEAN_FILES=()
while IFS= read -r f; do
  LEAN_FILES+=("$f")
done < <(find DegSeqVizing.lean PalomarChallenge.lean PalomarSolution.lean Audit.lean DegSeqVizing -name '*.lean' | LC_ALL=C sort)

if [[ "${#LEAN_FILES[@]}" -ne 14 ]]; then
  echo "FAIL: expected 14 .lean files, found ${#LEAN_FILES[@]}" >&2
  exit 1
fi

python3 - "${LEAN_FILES[@]}" <<'PY'
import re, sys

def strip_lean_comments(src: str) -> str:
    out = []
    i, n, depth = 0, len(src), 0
    in_str = False
    while i < n:
        ch = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if depth > 0:
            if ch == "/" and nxt == "-":
                depth += 1
                i += 2
            elif ch == "-" and nxt == "/":
                depth -= 1
                i += 2
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
        elif in_str:
            out.append(ch)
            if ch == "\\" and i + 1 < n:
                out.append(nxt)
                i += 2
            elif ch == '"':
                in_str = False
                i += 1
            else:
                i += 1
        else:
            if ch == "/" and nxt == "-":
                depth = 1
                i += 2
            elif ch == "-" and nxt == "-":
                while i < n and src[i] != "\n":
                    i += 1
            elif ch == '"':
                in_str = True
                out.append(ch)
                i += 1
            else:
                out.append(ch)
                i += 1
    return "".join(out)

FORBIDDEN_PROOF = re.compile(r"\b(sorry|admit|native_decide|implemented_by|skipKernelTC)\b|@\[extern|^\s*(unsafe|axiom)\b", re.M)
FORBIDDEN_CHALLENGE = re.compile(r"\b(admit|native_decide|implemented_by|skipKernelTC)\b|@\[extern|^\s*(unsafe|axiom)\b", re.M)
for path in sys.argv[1:]:
    text = open(path, encoding="utf-8").read()
    first = text.splitlines()[0] if text.splitlines() else ""
    if first != "module":
        sys.exit(f"FAIL: {path} missing leading 'module' header")
    code = strip_lean_comments(text)
    pat = FORBIDDEN_CHALLENGE if path == "PalomarChallenge.lean" else FORBIDDEN_PROOF
    m = pat.search(code)
    if m:
        sys.exit(f"FAIL: forbidden token {m.group(0)!r} in {path}")
PY
echo "  PASS: All ${#LEAN_FILES[@]} files start with 'module'; zero forbidden tokens in all proof files."

if [[ "$SKIP_BUILD" -eq 0 ]]; then
  echo "=== Gate 2: Strict build (lake build --wfail) ==="
  lake build --wfail
  echo "  PASS: lake build --wfail succeeded with 0 errors and 0 warnings."
fi

if [[ "$BUILD_ONLY" -eq 1 ]]; then
  echo "Build-only mode complete (Gates 1-2 passed)."
  exit 0
fi

echo "=== Gate 3: Independent kernel replay (leanchecker) ==="
lake env leanchecker DegSeqVizing
lake env leanchecker PalomarSolution
lake env leanchecker Audit
echo "  PASS: leanchecker verified DegSeqVizing, PalomarSolution, and Audit cleanly."

echo "=== Gate 4: Axiom audit (Audit.lean) ==="
AUDIT_OUT="$(lake env lean Audit.lean 2>&1)"
python3 - "$AUDIT_OUT" <<'PY'
import re, sys

out = sys.argv[1]
allowed = {"propext", "Classical.choice", "Quot.sound"}
matches = re.findall(r"'([^']+)'\s+depends on axioms:\s*\[([^\]]+)\]", out, flags=re.S)
if len(matches) != 76:
    sys.exit(f"FAIL: expected 76 audited declarations (38 DegSeqVizing + 38 PalomarDegSeq), saw {len(matches)}")
bad = []
for decl, ax_str in matches:
    axs = [a.strip() for a in ax_str.split(",") if a.strip()]
    extra = [a for a in axs if a not in allowed]
    if extra:
        bad.append((decl, extra))
if bad:
    for decl, extra in bad:
        print(f"FAIL: non-standard axioms {extra} in {decl}", file=sys.stderr)
    sys.exit(1)
print("  PASS: All 76/76 audited declarations depend strictly on [propext, Classical.choice, Quot.sound].")
PY
echo "ALL 4 LEAN GATES PASSED."
