#!/usr/bin/env python3
"""Independent CNF for the AG(3,9) (3,6) problem — PaperAG39 verification.

Written from the definitions only; no code from the supplement is imported.  Geometry is rebuilt
here from GF(9) = F3[i]/(i^2+1); cardinality is a sequential counter with full equivalence
(s[i][j] <-> at least j+1 of the first i+1 literals), not a totalizer.

Constraint set (paper Section 5), for a set K of points of AG(3,9):
  (L) every line: sum of x over its 9 points is 3 or 6;  y_l <-> (sum = 6)
  (C) every plane s and direction d in s: sum of y over the 9 lines of s in direction d
      is 3 or 6;  z_s <-> (sum = 6)
  (P) every parallel class: sum of z over its 9 planes is 3
  (D) every line l: sum of z over the 10 planes through l is 2 or 5;  y_l <-> (sum = 5)
  (U) units: B (vertical 6-secants), P not in K, S_P (directions through P), planes through P,
      vertical planes over B

Modes:
  python3 independent_encoder.py --selfcheck           exhaustive gate tests + planar control
  python3 independent_encoder.py --build OUTDIR [tag]   write OUTDIR/<tag>.cnf for the 29 cubes
"""
import sys, os, json, itertools, hashlib

SUPP = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                    'supplement/ag39-type36-supplement')

# ---------------------------------------------------------------- GF(9) = F3[i]/(i^2+1), code a+3b
def _mul(x, y):
    a, b = x % 3, x // 3; c, d = y % 3, y // 3
    return (a * c - b * d) % 3 + 3 * ((a * d + b * c) % 3)
def _add(x, y):
    a, b = x % 3, x // 3; c, d = y % 3, y // 3
    return (a + c) % 3 + 3 * ((b + d) % 3)
MUL = [[_mul(i, j) for j in range(9)] for i in range(9)]
ADD = [[_add(i, j) for j in range(9)] for i in range(9)]
NEG = [None] * 9
for x in range(9):
    a, b = x % 3, x // 3
    NEG[x] = (-a) % 3 + 3 * ((-b) % 3)
SUB = [[ADD[i][NEG[j]] for j in range(9)] for i in range(9)]
assert all(ADD[x][NEG[x]] == 0 and SUB[x][x] == 0 for x in range(9))
INV = [None] + [next(j for j in range(1, 9) if MUL[i][j] == 1) for i in range(1, 9)]

def norm_vec(v):
    for c in v:
        if c != 0:
            inv = INV[c]
            return tuple(MUL[inv][x] for x in v)
    return None
def dot(n, v):
    return ADD[ADD[MUL[n[0]][v[0]]][MUL[n[1]][v[1]]]][MUL[n[2]][v[2]]]

# ---------------------------------------------------------------- geometry
PTS3 = [(a, b, c) for a in range(9) for b in range(9) for c in range(9)]
PID = {p: i for i, p in enumerate(PTS3)}
DIRS = sorted({norm_vec(v) for v in PTS3 if v != (0, 0, 0)})
assert len(DIRS) == 91
ONE = (1, 0, 0) in DIRS

def line_pts(p, d):
    return frozenset((ADD[p[0]][MUL[t][d[0]]], ADD[p[1]][MUL[t][d[1]]], ADD[p[2]][MUL[t][d[2]]]) for t in range(9))

LINES = []
_seen = set()
for d in DIRS:
    for p in PTS3:
        L = line_pts(p, d)
        if L not in _seen:
            _seen.add(L); LINES.append(tuple(sorted(PID[q] for q in L)))
assert len(LINES) == 7371
LID = {frozenset(L): i for i, L in enumerate(LINES)}
LINEDIR = []
for L in LINES:
    pts = [PTS3[j] for j in L]
    LINEDIR.append(DIRS.index(norm_vec(tuple(SUB[pts[1][k]][pts[0][k]] for k in range(3)))))

PLANES = [(ni, h) for ni in range(91) for h in range(9)]
PLPTS = [[PID[p] for p in PTS3 if dot(DIRS[ni], p) == h] for (ni, h) in PLANES]
assert len(PLANES) == 819 and all(len(s) == 81 for s in PLPTS)
PLOF = [[] for _ in LINES]
for sid, S in enumerate(PLPTS):
    SS = set(S)
    for i, L in enumerate(LINES):
        if set(L) <= SS: PLOF[i].append(sid)
assert all(len(t) == 10 for t in PLOF)
GROUPS = {}
for sid, S in enumerate(PLPTS):
    SS = set(S)
    for i, L in enumerate(LINES):
        if set(L) <= SS: GROUPS.setdefault((sid, LINEDIR[i]), []).append(i)
assert len(GROUPS) == 8190 and all(len(v) == 9 for v in GROUPS.values())
LINEOF = [[] for _ in PTS3]
for i, L in enumerate(LINES):
    for q in L: LINEOF[q].append(i)
assert all(len(t) == 91 for t in LINEOF)

def line_id(p, d):
    return LID[frozenset(PID[q] for q in line_pts(p, DIRS[d]))]

# ---------------------------------------------------------------- CNF
class CNF:
    def __init__(self):
        self.nv = 0; self.cls = []
    def var(self):
        self.nv += 1; return self.nv
    def add(self, c):
        c = tuple(c)
        assert c, 'empty clause'
        self.cls.append(c)
    def write(self, fn, comment):
        with open(fn, 'w') as f:
            f.write('c %s\n' % comment)
            f.write('p cnf %d %d\n' % (self.nv, len(self.cls)))
            f.write(''.join(' '.join(map(str, c)) + ' 0\n' for c in self.cls))

def counter(cnf, lits, k):
    """ge[j] <-> (sum lits >= j+1) for j = 0..k-1, exactly (both directions)."""
    n = len(lits)
    s = [[cnf.var() for _ in range(k)] for _ in range(n)]
    for j in range(k):
        # i = 0
        if j == 0:
            cnf.add([-lits[0], s[0][0]]); cnf.add([-s[0][0], lits[0]])
        else:
            cnf.add([-s[0][j]])                       # one literal cannot reach 2
    for i in range(1, n):
        cnf.add([-s[i - 1][0], s[i][0]]); cnf.add([-lits[i], s[i][0]])
        cnf.add([s[i - 1][0], lits[i], -s[i][0]])
        for j in range(1, k):
            cnf.add([-s[i - 1][j], s[i][j]])                       # prev >= j+1  -> new
            cnf.add([-s[i - 1][j - 1], -lits[i], s[i][j]])         # prev >= j and lit -> new
            cnf.add([s[i - 1][j], s[i - 1][j - 1], -s[i][j]])     # new -> prev >= j+1 or ...
            cnf.add([s[i - 1][j], lits[i], -s[i][j]])              # new -> ... or lit
    return [s[n - 1][j] for j in range(k)]

def sum_in(cnf, lits, allowed, kmax=None):
    """force sum(lits) in allowed (subset of 0..len(lits)); returns ge[0..n-1]."""
    n = len(lits)
    ge = counter(cnf, lits, n)                        # ge[j] <-> sum >= j+1
    def g(j):
        if j <= 0: return None                        # constant true
        return ge[j - 1]
    for t in range(0, n):
        if t in allowed: continue
        if t == 0:
            cnf.add([g(1)])
        else:
            cnf.add([-g(t), g(t + 1)])
    if n not in allowed:
        cnf.add([-g(n)])
    return ge

def iff_and_not(cnf, var, a, b_not):
    """var <-> (a and not b_not)"""
    cnf.add([-var, a]); cnf.add([-var, -b_not]); cnf.add([-a, b_not, var])



# ---------------------------------------------------------------- fast variant: merge-tree totalizer
def totalizer(cnf, lits, T):
    """outputs o[j] <-> (sum lits >= j+1), j < min(n,T); merge-tree, re-implemented here."""
    n = len(lits)
    if n == 1:
        return [lits[0]]
    mid = n // 2
    A = totalizer(cnf, lits[:mid], T); B = totalizer(cnf, lits[mid:], T)
    m = min(n, T); O = [cnf.var() for _ in range(m)]
    la, lb = len(A), len(B)
    for a in range(la + 1):
        for b in range(lb + 1):
            s = a + b
            if s >= 1:
                c = ([-A[a - 1]] if a else []) + ([-B[b - 1]] if b else []) + [O[min(s, m) - 1]]
                cnf.add(c)
            if s + 1 <= m:
                c = [-O[s]] + ([A[a]] if a < la else []) + ([B[b]] if b < lb else [])
                cnf.add(c)
    return O

def sum_in_fast(cnf, lits, allowed, T):
    """force sum(lits) in allowed; T = number of outputs (>= max needed threshold)."""
    o = totalizer(cnf, lits, T)
    n = len(lits)
    g = lambda j: (None if j <= 0 else (False if j > len(o) else o[j - 1]))
    for t in range(0, n):
        if t in allowed: continue
        if t == 0: cnf.add([g(1)])
        elif t < len(o): cnf.add([-g(t), g(t + 1)])
        else: cnf.add([-g(len(o))])
    if n not in allowed and len(o) >= n: cnf.add([-g(n)])
    return o

# ---------------------------------------------------------------- the 3D instance
def build(units=True, fast=False):
    SI = sum_in_fast if fast else sum_in
    TT = (7, 4, 6)
    def gate(lits, allowed, idx):
        return SI(cnf, lits, allowed, TT[idx])
    cnf = CNF()
    x = [cnf.var() for _ in range(729)]
    y = [None] * 7371
    for i, L in enumerate(LINES):
        ge = gate([x[p] for p in L], {3, 6}, 0)
        y[i] = cnf.var()
        iff_and_not(cnf, y[i], ge[5], ge[6])          # sum=6  <=> ge[5] and not ge[6]
    z = [None] * 819
    for (s, d), js in GROUPS.items():
        ge = gate([y[j] for j in js], {3, 6}, 0)
        if z[s] is None:
            z[s] = cnf.var()
            iff_and_not(cnf, z[s], ge[5], ge[6])
        else:
            cnf.add([-z[s], ge[5]]); cnf.add([-z[s], -ge[6]]); cnf.add([-ge[5], ge[6], z[s]])
    for ni in range(91):
        gate([z[ni * 9 + h] for h in range(9)], {3}, 1)
    for i in range(7371):
        ge = gate([z[s] for s in PLOF[i]], {2, 5}, 2)
        cnf.add([-y[i], ge[4]]); cnf.add([-y[i], -ge[5]]); cnf.add([-ge[4], ge[5], y[i]])
    return cnf, x, y, z

def add_units(cnf, x, y, z, cls, rep):
    S = set(rep['S'])
    B = set(tuple(b) for b in rep['B'])
    p0 = tuple(rep['p0'])
    P = PID[(p0[0], p0[1], 0)]
    # B: the vertical line over (a,b) is a 6-secant iff (a,b) in B
    for (a, b) in [(a, b) for a in range(9) for b in range(9)]:
        d = DIRS.index((0, 0, 1))
        j = line_id((a, b, 0), d)
        cnf.add([y[j] if (a, b) in B else -y[j]])
    cnf.add([-x[P]])
    # S_P: the 91 lines through P
    S = set(rep['S'])
    for d in range(91):
        j = line_id(PTS3[P], d)
        cnf.add([y[j] if d in S else -y[j]])
    # planes through P: z = 1 iff the plane's 10 directions contain 5 points of S
    n_inf = {ni: {d for d in range(91) if dot(DIRS[ni], DIRS[d]) == 0} for ni in range(91)}
    for ni in range(91):
        for h in range(9):
            if dot(DIRS[ni], PTS3[P]) != h: continue
            sid = ni * 9 + h
            k5 = len(S & n_inf[ni])
            assert k5 in (2, 5), (ni, k5)
            cnf.add([z[sid] if k5 == 5 else -z[sid]])
    # vertical planes: n = (a,b,0); z = 1 iff the quotient line meets B in 6 points
    for ni, n in enumerate(DIRS):
        if n[2] != 0: continue
        for h in range(9):
            sid = ni * 9 + h
            nb = len({q for q in [(a, b, 0) for a in range(9) for b in range(9)]
                      if dot(n, q) == h} & {(a, b, 0) for (a, b) in B})
            assert nb in (3, 6), (n, h, nb)
            cnf.add([z[sid] if nb == 6 else -z[sid]])

# ---------------------------------------------------------------- gates selfcheck
def _propagate(clauses, assignment, nv):
    """unit propagation; returns (conflict, assignment list)"""
    val = [None] * (nv + 1)
    for l in assignment:
        v = abs(l); b = l > 0
        if val[v] is not None and val[v] != b: return True, val
        val[v] = b
    changed = True
    while changed:
        changed = False
        for c in clauses:
            unassigned = 0; satisfied = False; lit = 0
            for l in c:
                v = abs(l); b = val[v]
                if b is None: unassigned += 1; lit = l
                elif b == (l > 0): satisfied = True; break
            if satisfied: continue
            if unassigned == 0: return True, val
            if unassigned == 1:
                v = abs(lit); b = lit > 0
                if val[v] is not None and val[v] != b: return True, val
                if val[v] is None:
                    val[v] = b; changed = True
    return False, val

def selfcheck():
    ok = True
    for n in (5, 9):
        for allowed in ({3, 6}, {2, 5}, {3}, {0, 9}):
            bad = []
            for bits in itertools.product([0, 1], repeat=n):
                cnf = CNF(); xs = [cnf.var() for _ in range(n)]
                sum_in(cnf, xs, allowed)
                assum = [(xs[i] if b else -xs[i]) for i, b in enumerate(bits)]
                conf, _ = _propagate(cnf.cls, assum, cnf.nv)
                if conf == (sum(bits) in allowed):
                    bad.append(bits)
            if bad:
                ok = False
                print('SELFCHECK FAIL', n, allowed, bad[:3])
            else:
                print('gate ok  n=%d allowed=%s  (%d assignments)' % (n, sorted(allowed), 2 ** n))
    # planar control: AG(2,9), a known (3,6) 36-set satisfies the gates; a random 36-set does not
    P2 = [(a, b) for a in range(9) for b in range(9)]
    P2ID = {p: i for i, p in enumerate(P2)}
    D2 = sorted({norm_vec((a, b, 0))[:2] for (a, b) in P2 if (a, b) != (0, 0)})
    L2 = []
    seen = set()
    for d in D2:
        for p in P2:
            L = frozenset((ADD[p[0]][MUL[t][d[0]]], ADD[p[1]][MUL[t][d[1]]]) for t in range(9))
            if L not in seen: seen.add(L); L2.append(tuple(sorted(P2ID[q] for q in L)))
    assert len(L2) == 90
    B = [tuple(b) for b in json.load(open(SUPP + '/code/B36_class0.json'))]
    assert len(B) == 36
    def planar_cnf():
        cnf = CNF(); x = [cnf.var() for _ in range(81)]
        ys = []
        for L in L2:
            ge = gate([x[p] for p in L], {3, 6}, 0)
            yy = cnf.var(); iff_and_not(cnf, yy, ge[5], ge[6]); ys.append(yy)
        return cnf, x, ys
    for name, S in (('B36_class0', {P2ID[p] for p in B}), ('random36', {P2ID[p] for p in P2[:36]})):
        cnf, x, ys = planar_cnf()
        assum = [(x[i] if i in S else -x[i]) for i in range(81)]
        conf, _ = _propagate(cnf.cls, assum, cnf.nv)
        print('planar %s: conflict=%s (expected %s)' % (name, conf, name == 'random36'))
        if conf != (name == 'random36'): ok = False
    print('SELFCHECK', 'PASS' if ok else 'FAIL')
    return 0 if ok else 1

# ---------------------------------------------------------------- build the 29 cubes
def load_cubes():
    d = SUPP + '/code'
    out = []
    for cls in (0, 1):
        data = json.load(open(d + f'/S_c{cls}.json'))
        B = json.load(open(d + f'/B36_class{cls}.json'))
        for i, S in enumerate(data['reps']):
            out.append(dict(tag=f'zc{cls}_{i:02d}', cls=cls, p0=data['p0'], B=B, S=list(S)))
    return out

if __name__ == '__main__':
    if '--selfcheck' in sys.argv:
        sys.exit(selfcheck())
    if '--build' in sys.argv:
        outdir = sys.argv[sys.argv.index('--build') + 1]
        os.makedirs(outdir, exist_ok=True)
        want = sys.argv[sys.argv.index('--build') + 2:] or None
        cubes = load_cubes()
        if want:
            cubes = [c for c in cubes if c['tag'] in want]
        fast = '--fast' in sys.argv
        for c in cubes:
            cnf, x, y, z = build(fast=fast)
            add_units(cnf, x, y, z, c['cls'], c)
            fn = os.path.join(outdir, c['tag'] + '.cnf')
            cnf.write(fn, 'independent AG(3,9) (3,6) encoding, %s' % c['tag'])
            print(c['tag'], cnf.nv, len(cnf.cls), hashlib.sha256(open(fn, 'rb').read()).hexdigest()[:16], flush=True)
        sys.exit(0)
    print(__doc__)
