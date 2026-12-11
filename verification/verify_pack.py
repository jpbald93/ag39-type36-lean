#!/usr/bin/env python3
"""Verify this deposit from its own contents: SHA256SUMS, record counts, paper build inputs."""
import hashlib, os, sys, json
B = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))   # pack root
bad = 0; n = 0
for line in open(os.path.join(B, 'SHA256SUMS')):
    h, p = line.split(None, 1); p = p.strip()
    fp = os.path.join(B, p)
    if not os.path.exists(fp):
        print('MISSING', p); bad += 1; continue
    g = hashlib.sha256(open(fp, 'rb').read()).hexdigest()
    n += 1
    if g != h: print('MISMATCH', p); bad += 1
print('SHA256SUMS: %d files checked, %d bad' % (n, bad))
for f, k in (('verification/cubes_jack.jsonl', 29), ('verification/cubes_john.jsonl', 29)):
    c = sum(1 for l in open(os.path.join(B, f)) if l.strip())
    print('%s: %d records (expected %d)' % (f, c, k))
    if c != k: bad += 1
sys.exit(1 if bad else 0)
