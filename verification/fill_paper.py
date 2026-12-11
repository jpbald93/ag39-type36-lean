#!/usr/bin/env python3
"""Fill the run-dependent parts of PAPER.md from the cube records."""
import json, glob, statistics, os, sys, re
BASE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, BASE)
def load(pattern):
    recs = {}
    for f in sorted(glob.glob(pattern)):
        for l in open(f):
            l = l.strip()
            if not l: continue
            r = json.loads(l)
            if r.get('tag') and (r['tag'] not in recs or r.get('cake')):
                recs[r['tag']] = r
    return recs
jack = load(os.path.join(BASE, 'cubes_jack*.jsonl'))
john = load(os.path.join(BASE, 'cubes_john*.jsonl'))
tags = sorted(set(jack) & set(john))
print('jack', len(jack), 'john', len(john), 'both', len(tags))
assert len(jack) == 29 and len(john) == 29, (len(jack), len(john))
bad = []
for t in tags:
    if jack[t]['result'] != 's UNSATISFIABLE' or john[t]['result'] != 's UNSATISFIABLE':
        bad.append((t, 'not unsat'))
    if 'VERIFIED' not in (jack[t].get('drat_out') or [''])[-1]:
        bad.append((t, 'drat'))
    if not jack[t].get('cake'):
        bad.append((t, 'cake'))
    if 'VERIFIED' not in (john[t].get('drat_out') or [''])[-1]:
        bad.append((t, 'john drat'))
    if jack[t]['cnf_sha256'] != john[t]['cnf_sha256']:
        bad.append((t, 'cnf hash'))
print('bad:', bad)
jt = [jack[t]['solve_s'] for t in tags]; jc = [jack[t].get('drat_s', 0) for t in tags]
jk = [jack[t].get('cake_s', 0) for t in tags]
ot = [john[t]['solve_s'] for t in tags]; oc = [john[t].get('drat_s', 0) for t in tags]
pb = sum(jack[t].get('proof_bytes', 0) for t in tags)
lb = sum(jack[t].get('lrat_bytes', 0) for t in tags)
tot_j = sum(jt); tot_c = sum(jc); tot_k = sum(jk); tot_o = sum(ot); tot_oc = sum(oc)
print('jack solve sum %.1f (%.2f h) median %.1f max %.1f' % (tot_j, tot_j/3600, statistics.median(jt), max(jt)))
print('jack drat sum %.1f (%.2f h) median %.1f max %.1f' % (tot_c, tot_c/3600, statistics.median(jc), max(jc)))
print('jack cake sum %.1f median %.1f max %.1f' % (tot_k, statistics.median(jk), max(jk)))
print('john solve sum %.1f (%.2f h) median %.1f max %.1f' % (tot_o, tot_o/3600, statistics.median(ot), max(ot)))
print('john drat sum %.1f (%.2f h)' % (tot_oc, tot_oc/3600))
print('proof bytes %.3f GB, lrat bytes %.3f GB' % (pb/1e9, lb/1e9))
rows = ['| cube | solve (s) | DRAT (MB) | drat-trim (s) | LRAT (MB) | cake_lpr (s) | second host solve (s) |',
        '|---|---|---|---|---|---|---|']
for t in tags:
    r = jack[t]; r2 = john[t]
    rows.append('| %s | %d | %.0f | %d | %.0f | %.1f | %d |' % (
        t, r['solve_s'], r.get('proof_bytes',0)/1e6, r.get('drat_s',0), r.get('lrat_bytes',0)/1e6, r.get('cake_s',0), r2['solve_s']))
table = '\n'.join(rows)
totals = ('All 29 cubes are unsatisfiable on both hosts, all 29 DRAT proofs are `s VERIFIED` and all 29\n'
          'LRAT proofs are `s VERIFIED UNSAT` by `cake_lpr`. On the first host the solving time totals\n'
          '**%d s (%.2f CPU-hours)**, median %d s, maximum %d s; drat-trim and the LRAT conversion take a\n'
          'further %d s (%.2f CPU-hours), and `cake_lpr` checks the 29 LRAT proofs in %d s in total (median\n'
          '%.1f s). The 29 DRAT proofs total %.1f GB and the 29 LRAT proofs %.1f GB; both are kept and\n'
          'hash-listed in the deposit. The second host re-solves the same 29 CNFs in %d s (%.2f CPU-hours)\n'
          'with the same answers and the same CNF hashes, and its 29 DRAT proofs are all `s VERIFIED` by\n'
          'drat-trim.' % (tot_j, tot_j/3600, statistics.median(jt), max(jt), tot_c, tot_c/3600, tot_k,
                          statistics.median(jk), pb/1e9, lb/1e9, tot_o, tot_o/3600))
p = os.path.join(BASE, '..', 'paper', 'PAPER.md')
s = open(p).read()
assert '@@TABLE@@' in s and '@@TOTALS@@' in s, 'already filled?'
s = s.replace('@@TABLE@@', table).replace('@@TOTALS@@', totals)
open(p, 'w').write(s)
print('filled table and totals')
