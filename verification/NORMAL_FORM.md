# Normal-form recomputation (2026-12-11)

All commands run from the supplement's `code/` directory.

```
$ python3 enumS.py 0 0 0 S0.json     # 11 340 compatible S, Stab_Aut(B)(p0) order 2, 11 orbits
orbits: 11 sizes [324, 648, 648, 648, 1296, 1296, 1296, 1296, 1296, 1296, 1296]
$ python3 enumS.py 1 0 0 S1.json     # 11 340 compatible S, Stab order 1, 18 orbits
orbits: 18 sizes [324, 648 ×17]
$ python3 burnside.py 0 0 0          # Burnside orbits 11.0 (group order 1296)
$ python3 burnside.py 1 0 0          # Burnside orbits 18.0 (group order 648)
$ python3 autB.py                    # class 0 |Aut| 2 (fixed points (0,0),(3,3),…), class 1 |Aut| 3
```

The regenerated representative lists are set-equal to the shipped `S_c0.json` and `S_c1.json`
(11 and 18 sets, sizes identical). `check_geom.py` prints `geometry checks OK`.

The brute-force count of all images of the three (2,5)-representatives under PΓL(3,9) is the
supplement's `allimg.c` (42 456 960 matrices, with and without Frobenius, no pruning). Its output
is `allimg.out`: `distinct sets containing dinf: 2752704  with pattern c0: 11340  with pattern c1:
11340`, matching 84 913 920(1/80+1/26+1/16)(26/91) = 2 752 704. Re-run at this date: see the log
line below.

```
$ gcc -O3 -o allimg allimg.c && python3 dump_gf.py && ./allimg gf.txt pat_c0.txt pat_c1.txt
```

Re-run 2026-12-11 on jack (one core, no pruning): output exactly
`distinct sets containing dinf: 2752704  with pattern c0: 11340  with pattern c1: 11340`, the same
line as the shipped `allimg.out`. Log: `allimg_rerun.log` in the deposit.
