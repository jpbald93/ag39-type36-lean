#!/bin/bash
# tests/tamper.sh — six planted defects for PaperAG39.
# Each defect is applied to a copy, the module is typechecked, and the mutant MUST be rejected.
set -u
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p checks/evidence
LOG=checks/evidence/tamper_last.log
: > "$LOG"
log() { printf '%s\n' "$*" >> "$LOG"; }
FAILED=0

mutate() {
  local f="$1" expr="$2"
  cp "$f" "$f.bak"
  python3 - "$f" "$expr" <<'PY'
import sys
f, expr = sys.argv[1], sys.argv[2]
s = open(f).read()
t = eval(expr, {}, {"s": s})
assert t != s, "mutation did not change the file"
open(f, "w").write(t)
PY
  if [ $? -ne 0 ]; then log "MUTATION-FAILED-TO-APPLY $f"; FAILED=1; cp "$f.bak" "$f"; rm -f "$f.bak"; return 1; fi
}

check() {
  local name="$1" f="$2" expr="$3"
  mutate "$f" "$expr" || return
  out=$(lake env lean "$f" 2>&1); rc=$?
  if [ "$rc" -eq 0 ]; then
    log "NOT OK $name survived"; log "$(printf '%s\n' "$out" | tail -15)"
    echo "NOT OK $name survived"; FAILED=1
  else
    log "ok $name rejected (exit $rc)"; log "$(printf '%s\n' "$out" | tail -6)"
    echo "ok $name rejected"
  fi
  cp "$f.bak" "$f"; rm -f "$f.bak"
}

F=AG39/AffineTypeThreeSix.lean

check t1_sizes_ag3_numeral $F 's.replace("quad 91 7371 k = 0 ↔ k = 351", "quad 91 7371 k = 0 ↔ k = 350")'
check t2_projection_coeff $F 's.replace("(27 + 3 * b = 36 ∨ 27 + 3 * b = 45)", "(27 + 2 * b = 36 ∨ 27 + 2 * b = 45)")'
check t3_plane45_concl $F 's.replace("36 * (9 - z) + 45 * z = 351 ↔ z = 3", "36 * (9 - z) + 45 * z = 351 ↔ z = 4")'
check t4_line45_offset $F 's.replace("360 + 9 * z = 351 + 9 * t ↔ z + 1 = t", "360 + 9 * z = 351 + 9 * t ↔ z = t")'
check t5_B36_size $F 's.replace("6 * b + 3 * (81 - b) = 351 ↔ b = 36", "6 * b + 3 * (81 - b) = 351 ↔ b = 45")'
check t6_orbit_sum $F 's.replace("324 + 3 * 648 + 7 * 1296 = 11340", "324 + 3 * 648 + 7 * 1296 = 11341")'

if [ $FAILED -eq 0 ]; then echo "TAMPER PASS (6 defects rejected)"; echo "TAMPERING TESTS REJECTED (6/6)"; else echo "TAMPER FAIL"; exit 1; fi
