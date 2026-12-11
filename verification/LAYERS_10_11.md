# Layers 10 and 11 — definition bridges and name/line anchors

## Layer 10 — definition bridges

The module has one locally defined notion, `quad r L k` (`AG39/AffineTypeThreeSix.lean:14`): the
polynomial `k(k−1) + rk − 9rk + 18L` that the paper's hand count identifies with
Σ_ℓ (t_ℓ−3)(t_ℓ−6). The bridge module `AG39/Bridge.lean` adds one lemma per parameter set used in
the paper, showing that `quad` at the AG(2,9), AG(3,9) and AG(4,9) counts is exactly the printed
product: `quad_ag2_eq` (`= (k−36)(k−45)`), `quad_ag3_eq` (`= (k−351)(k−378)`) and `quad_ag4_eq`
(`= (k−3240)(k−3321)`). These join the gate's required list (24 declarations).

Known gap, stated in the module docstring and in the paper's §4.5: the identification of `quad` with
the incidence sum is not formalised, because the module has no incidence structure. A bridge in the
strict sense (a proof that the polynomial equals the sum over the lines of a configuration) would
need a formal AG(3,9); that is out of scope and is the paper's interpretation gap.

## Layer 11 — name and line anchors

Every `AG39/...lean:NN` anchor in `PAPER.md` was checked against the tree at `ba7f879`
(`check_paper_format.py --lean-tree lean`): 0 failures. The anchors are:

| anchor | declaration |
|---|---|
| `AG39/AffineTypeThreeSix.lean:28` | `sizes_ag3` |
| `:54` | `projection` |
| `:87` | `star_out` |
| `:91` | `star_out_plane` |
| `:109` | `orbit_sums` |
| `:117` | `cl_two_degrees` |
| `:128` | `plane_45_count` |
| `:133` | `line_45_planes` |
| `:138` | `six_secant_set_size` |

The paper also names `quad`, `sizes_ag2`, `sizes_ag4`, `complement`, `star`, `star_plane`,
`six_secants`, `cl_parameter`, `planar_count`, `pattern`, `pattern_match`, `cube_count`,
`quad_ag2_eq`, `quad_ag3_eq`, `quad_ag4_eq`; all exist in the pinned tree (`gate.sh` requires all
24). No anchor points at a line that is not a declaration; the tree is clean at the pin
(`git status --porcelain` empty).
