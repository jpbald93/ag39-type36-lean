#!/usr/bin/env python3
"""Re-derive every figure of the paper's §4.1 from the two cube-record files."""
import json, glob, statistics, os, sys
B = os.path.dirname(os.path.abspath(__file__))
def load(pat):
    recs = {}
    for f in sorted(glob.glob(os.path.join(B, pat))):
        for l in open(f):
            r = json.loads(l)
            if r.get('tag') and (r['tag'] not in recs or r.get('cake')):
                recs[r['tag']] = r
    return recs
J = load('cubes_jack*.jsonl'); O = load('cubes_john*.jsonl')
print('records: jack %d, john %d, both %d' % (len(J), len(O), len(set(J) & set(O))))
for name, R in (('jack', J), ('john', O)):
    tags = sorted(R)
    s = [R[t]['solve_s'] for t in tags]
    print('%s: %d cubes; UNSAT %d; solve total %d s (%.2f h), median %.0f, max %.0f' % (
        name, len(tags), sum(1 for t in tags if R[t]['result'] == 's UNSATISFIABLE'),
        sum(s), sum(s)/3600, statistics.median(s), max(s)))
tags = sorted(set(J) & set(O))
assert len(tags) == 29, tags
assert all(J[t]['result'] == 's UNSATISFIABLE' and O[t]['result'] == 's UNSATISFIABLE' for t in tags)
assert all(J[t].get('cake') for t in tags)
assert all('VERIFIED' in (J[t].get('drat_out') or [''])[-1] for t in tags)
assert all('VERIFIED' in (O[t].get('drat_out') or [''])[-1] for t in tags)
assert all(J[t]['cnf_sha256'] == O[t]['cnf_sha256'] for t in tags)
pc = sum(J[t]['drat_s'] for t in tags); ck = sum(J[t].get('cake_s', 0) for t in tags)
print('drat-trim+LRAT total %d s (%.2f h), median %.0f, max %.0f' % (pc, pc/3600,
      statistics.median([J[t]['drat_s'] for t in tags]), max(J[t]['drat_s'] for t in tags)))
print('cake_lpr total %.1f s, median %.1f, max %.1f' % (ck, statistics.median([J[t]['cake_s'] for t in tags]), max(J[t]['cake_s'] for t in tags)))
print('DRAT %.2f GB, LRAT %.2f GB' % (sum(J[t]['proof_bytes'] for t in tags)/1e9, sum(J[t]['lrat_bytes'] for t in tags)/1e9))
print('john drat total %d s (%.2f h)' % (sum(O[t]['drat_s'] for t in tags), sum(O[t]['drat_s'] for t in tags)/3600))
print('identical DRAT proof hashes across hosts: %d/29' % sum(1 for t in tags if J[t]['proof_sha256'] == O[t]['proof_sha256']))
