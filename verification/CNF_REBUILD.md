# CNF rebuild and hash comparison (2026-12-11)

Machine: this container (Python 3, numpy 2.4.3). Supplement: `ag39-type36-supplement`.

```
$ python3 code/build3.py            # run in a scratch dir holding S_c0.json, S_c1.json
base 644918 3116113
units written 29
```

* The rebuilt base clause body (the two DIMACS header lines `c …` and `p cnf 644918 3116113` removed)
  has SHA-256 `39db375b6304d24b9b584f7108793ada3b62908975e666cf991255d24e5a98dc`, equal to the shipped
  `cnf/base.cnf.xz` (decompressed, SHA-256 `39db375b…5a98dc`). The shipped file **has no DIMACS
  header**; the runner prepends `p cnf <nvars> <nclauses>` before use, so the assembled cube is a
  valid DIMACS file. Rebuilding *with* `build3.py`'s own header gives `97519332…`, i.e. the same
  clause body with the two header lines present. The paper's draft says "reproduces it byte for
  byte"; that is true of the clause body, not of the shipped file, and the paper now says so.
* Every `cnf/units/<tag>.units` file matches `SHA256SUMS` (29/29).
* Every assembled cube `p cnf 644918 3116456` + base + units has the SHA-256 recorded in
  `cnf/cubes.json` (29/29).
* `python3 code/check_geom.py` → `geometry checks OK` (819 planes of 81 points; 8190 plane-direction
  groups of 9 disjoint lines; 7371 lines each in 10 planes; parallel classes partition the space;
  every plane has 10 directions).
* `python3 code/enumS.py 0 0 0 S0.json` → 11 340 compatible S, 11 orbits (sizes 324, 3×648, 7×1296);
  `python3 code/enumS.py 1 0 0 S1.json` → 11 340, 18 orbits (324, 17×648). The representative lists
  are set-equal to `code/S_c0.json`, `code/S_c1.json`.
* `python3 code/burnside.py 0 0 0` → `Burnside orbits 11.0` (group 1296); `1 0 0` → `18.0` (group 648).
