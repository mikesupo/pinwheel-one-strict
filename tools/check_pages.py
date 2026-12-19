"""Check the table on page 6, three schedules on pages 10 and 18,
and the counts on page 16. Requires PyMuPDF. Run without -O.
"""
# Copyright 2026 Michael S. Moniz
# SPDX-License-Identifier: Apache-2.0
from pathlib import Path
from collections import Counter
import fitz
import re
import unicodedata
if not __debug__:
    raise RuntimeError("Enable assertions to run these checks")
root=Path(__file__).resolve().parents[1]
pdf=fitz.open(root/'SAIL_Pinwheel_One_Strict_v1_0.pdf')
txt=(root/'SAIL_Pinwheel_One_Strict_v1_0.txt').read_text(encoding='utf-8')
assert len(pdf)==18 and pdf.metadata["author"]=="Michael S. Moniz"
assert len(pdf.get_toc())==16 and sum(len(p.get_links()) for p in pdf)==8
for p in pdf:
    assert 'v1.0' in p.get_text() and '\ufffd' not in p.get_text()
def norm(text):
    return ' '.join(unicodedata.normalize('NFKC',text.replace('\xad\n','')).split())
for pg,phrase in [(1,'The same instance always admits a schedule in rounds within the limit.'),
                  (8,'Their local positions'),(8,'its visits lie in rows 1 through k in order'),
                  (16,'negative answers, which have no independently checked certificates.'),
                  (17,'The preprint has not undergone external peer review.')]:
    assert phrase in norm(txt) and phrase in norm(pdf[pg-1].get_text()),phrase
print('Manuscript passages present in text and PDF.')
# Read the PDF cells in their printed positions.
words=pdf[5].get_text('words')
start=next(i for i,w in enumerate(words) if w[4]=='Visits')
table=[words[start+13*r:start+13*(r+1)] for r in range(6)]
assert [v[4] for v in table[0][1:]]==list(map(str,range(5,17)))
score=Counter()
for k,row in enumerate(table[1:],4):
    assert row[0][4]==str(k) and len(row)==13
    h=k-1
    for j,n in enumerate(range(5,17),1):
        w=row[j]
        assert abs(w[0]+w[2]-table[0][j][0]-table[0][j][2])<2
        assert abs(w[1]+w[3]-row[0][1]-row[0][3])<3
        fixed=any(max(h+2,h*a+1)<=n<=(2*h-1)*a-1 for a in range(1,n))
        sym='–' if n<k+1 else '×' if n in (2*k-3,2*k-2) else '＋'
        assert w[4]==sym and fixed==(sym=='＋'), (k,n,w[4])
        score[sym]+=1
assert sum(score.values())==60
print('Page 6 PASS. All 60 cells agree with both (R) and (S).',dict(score))
# Compare the text schedules and PDF table with the actual 84 cells in the visual guide.
guide=pdf[17].get_text()
items=pdf[9].get_text().split('SCHEDULE IN ROW ORDER\nE\nL\n')[1].splitlines()
panels=re.split('REPEATED TASKS\n|FOUR ROUNDS\n',guide)[1:]
assert len(panels)==3
for j,panel in enumerate(panels):
    word=''.join(panel.splitlines()[:28])
    rows=[word[p:p+7] for p in range(0,28,7)]
    assert ' '.join(rows)==items[3*j] and ' '.join(rows) in txt
    E=L=0
    for label,f in zip('XABCDEF',(9,5,5,5,6,6,6)):
        visits=[i for i,c in enumerate(word) if c==label]
        assert len(visits)==4
        gaps=[y-x for x,y in zip(visits,visits[1:])]
        assert min(gaps)>=f
        E+=sum(t<7 for t in gaps)
        L+=int(min(gaps)<7)
    bad=[i+1 for i,r in enumerate(rows) if len(set(r))!=7]
    assert bad==([2,3] if j==0 else [])
    assert [str(E),str(L)]==items[3*j+1:3*j+3]
    assert norm(panel.splitlines()[28])==f'L= {L} E= {E}'
    print('Pages 10 and 18 PASS.',j+1,'E',E,'L',L,'repeated rows',bad)
actual=pdf[15].get_text().split('ADMITTING A FAILURE\n')[1].splitlines()[:20]
runs=(root/'verification/optional.log').read_text(encoding='utf-8')
for j in range(0,20,5):
    n,h,a,total,yes=map(int,actual[j:j+5])
    assert f'SAT {n} {h} {a} profiles {total} with failures {yes} ' in runs
    assert bool(yes)==(max(h+2,h*a+1)<=n<=(2*h-1)*a-1)
print('Page 16 PASS. All four rows match the logged profile counts.')
