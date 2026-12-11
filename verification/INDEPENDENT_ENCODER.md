# Independent encoder (verification cross-check)

`independent_encoder.py` (this directory) is written from the paper's definitions only; no code from
the supplement is imported. It rebuilds GF(9) = F3[i]/(i²+1), the 729 points, 7371 lines, 819
planes, the 8190 plane-direction groups and the line-plane incidences, assembles the same
constraint families as paper §3.4 (line 3/6 with y, plane-direction 3/6 with z, three z per class,
line in 2/5 z-planes with y), and adds the same units.

Two cardinality encodings were used:

* `sum_in` — a sequential counter with full equivalence (both directions);
* `sum_in_fast` — a merge-tree totalizer re-implemented here.

Both were tested exhaustively on every input assignment for the sizes used
((9,7) on {3,6}, (9,4) on {3}, (10,6) on {2,5}): the gate CNF is consistent exactly when the input
sum lies in the allowed set. The whole encoder was also checked on a genuine configuration: it
accepts the 36-point (3,6)-set of AG(2,9) (`code/B36_class0.json`), rejects a random 36-set, and
rejects a wrong sum in the gates (`--selfcheck`).

Results:

| run | encoder | cubes | verdict |
|---|---|---|---|
| 1 | sequential counter | 2 (zc0_01, zc0_02) | `s UNSATISFIABLE` (1559 s, 1628 s) |
| 2 | merge-tree totalizer | 29 | all `s UNSATISFIABLE`, total 26 036 s, median 877 s, max 1496 s |

Record: `independent_cubes.jsonl` (29), `independent_cubes_seq.jsonl` (2).

Limit: the encoder shares the *constraint families* with the paper's hand lemmas; what it
independently checks is the geometry, the incidence enumeration, the unit construction and the
clause assembly. It does not prove that the CNF is equisatisfiable with the definition of a set of
type (3,6) — that is the paper's hand argument, stated in §4.5.
