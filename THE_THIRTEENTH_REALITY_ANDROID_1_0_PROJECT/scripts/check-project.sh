#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
HTML="$ROOT/app/src/main/assets/index.html"
python3 - "$HTML" <<'PY'
import re,sys,tempfile,subprocess,os
s=open(sys.argv[1],encoding='utf-8').read()
blocks=re.findall(r'<script\b[^>]*>(.*?)</script\s*>',s,re.I|re.S)
print(f'HTML check: {len(blocks)} script blocks; {sum(bool(x.strip()) for x in blocks)} inline JavaScript blocks.')
with tempfile.TemporaryDirectory() as d:
    n=0
    for i,b in enumerate(blocks):
        if b.strip():
            p=os.path.join(d,f'{i}.js');open(p,'w',encoding='utf-8').write(b)
            subprocess.run(['node','--check',p],check=True,stdout=subprocess.DEVNULL)
            n+=1
print(f'PASS: embedded JavaScript syntax validation ({n} blocks).')
PY
sha256sum "$HTML"
