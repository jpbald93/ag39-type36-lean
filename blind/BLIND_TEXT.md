# Blind text (mathematics only)

Every statement below is quoted from the paper's prose, with all formal names, code, citations and
cross-references removed. The task: write one Lean 4 statement per numbered item, as a proposition
about integers or natural numbers, `:= by sorry`, named `blind_1`, `blind_2`, … in this order.
Use only Mathlib. Where the prose leaves a domain implicit, make the weakest assumption that makes
the statement true and record it in a comment `-- DOMAIN: …`.

## Item 1 (counting, planar)

In the affine plane of order 9, if a set of points meets every line in 3 or 6 points, then its size
k satisfies k² − 81k + 1620 = 0, that is (k − 36)(k − 45) = 0, so k is 36 or 45.

## Item 2 (counting, solid)

In the affine space of dimension 3 over the field with 9 elements, if a set of points meets every
line in 3 or 6 points, then its size k satisfies k² − 729k + 132678 = 0, that is
(k − 351)(k − 378) = 0, so k is 351 or 378.

## Item 3 (complement)

The affine space of dimension 3 over the field with 9 elements has 729 points; 729 − 351 = 378, and
9 − 3 = 6 while 9 − 6 = 3.

## Item 4 (plane section)

A plane containing a fixed direction has 9 lines of that direction. If b of them meet the set in 6
points and the rest in 3, the plane meets the set in 27 + 3b points. A section of 36 or 45 points
therefore has b = 3 or b = 6.

## Item 5 (parallel class)

A parallel class contains nine planes, each meeting the set in 36 or 45 points. If z of them meet it
in 45 points, then 36(9 − z) + 45z = 351, so z = 3.

## Item 6 (planes through a line)

The ten planes through a line cover the set, with the line counted ten times: the sum of the section
sizes is 351 + 9t, where t is the number of points of the set on the line. If z of the ten planes
meet the set in 45 points, then 360 + 9z = 351 + 9t, so z = t − 1.

## Item 7 (a direction's 6-secants)

The 81 lines of one direction partition the space. If b of them meet the set in 6 points and the rest
in 3, then 6b + 3(81 − b) = 351, so b = 36.

## Item 8 (star at a point of the set)

A point of the set lies on 91 lines. If a of them meet the set in 3 points and b in 6, then
a + b = 91 and 2a + 5b = 350, so a = 35 and b = 56 (when the set has 351 points).

## Item 9 (star at a point outside the set)

A point outside a 351-point set lies on 91 lines. If a of them meet the set in 3 points and b in 6,
then a + b = 91 and 3a + 6b = 351, so a = 65 and b = 26.

## Item 10 (pattern at p₀)

The 10 lines of the plane through a point p₀ of a 36-point planar set meet the set in 3 or 6 points,
and the sum of these 10 intersection sizes is 45 (the 36 points counted once, p₀ counted ten times:
35 + 10). If c of the 10 lines meet it in 6 points, then 3(10 − c) + 6c = 45, so c = 5.

## Item 11 (two degrees)

Let a and d be natural numbers with d > 0, a + d ≤ 91, and both a and a + d congruent to 6 modulo 10.
Let t₀ and t₁ be natural numbers at most 9 with 9a + t₀d = 324 and 9a + t₁d = 414. Then one of the
following holds: (a,d,t₀,t₁) = (36,10,0,9), or (36,30,0,3), or (26,30,3,6), or (16,30,6,9).

## Item 12 (orbit bookkeeping)

9 · 9 · 8 = 648; 324 + 3 · 648 + 7 · 1296 = 11340; 324 + 17 · 648 = 11340; 11 + 18 = 29.
