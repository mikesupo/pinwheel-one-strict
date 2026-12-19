"""Michael S. Moniz / S.A.I.L.  |  Paper II, version 1.0
Copyright 2026 Michael S. Moniz
SPDX-License-Identifier: Apache-2.0

Default tests and solver use standard Python 3.10+ with assertions enabled.
Run the paper checks
    python3 -I pinwheel.py
Optional extra check with python-sat (tested with version 1.9.dev27)
    python3 -I pinwheel.py sat
The optional command needs python-sat installed in the active interpreter
or virtual environment. It uses Section 3B before the proof of (R).
Solve one small case with k followed by the n requirements
    python3 -I pinwheel.py solve 3 10 4 5 6 6 6 6

Labels in the output are numbered 1 through n in input order.
Do not use -O. The general solver can use exponential space.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import factorial
from sys import argv

def load_order(values, a, h):
    """Minimize the number of items used to cover h bins, reconstruct an order."""
    # values is a descending list of (capped positive weight, task index).
    # We only need prefixes through the first certain yes.
    cutoff = (h-1)*(2*a-1)+a
    total = 0
    active = []
    for v in values:
        active.append(v)
        total += v[0]
        if total >= cutoff:
            break
    if total < h*a:
        return None
    by_weight = defaultdict(list)
    for w, i in active:
        by_weight[w].append(i)
    weights = sorted(by_weight, reverse=True)
    ranges = [range(len(by_weight[w])+1) for w in weights]
    dp, parent = {}, {}
    # Count vectors, one coordinate for each distinct weight.
    for c in product(*ranges):
        best = (-1, 0)
        for j, count in enumerate(c):
            if count == 0:
                continue
            prev = c[:j] + (count-1,) + c[j+1:]
            complete, r = dp[prev]
            r += weights[j]
            score = (complete+1, 0) if r >= a else (complete, r)
            if score > best:
                best = score
                parent[c] = (prev, j)
        dp[c] = max((0, 0), best)
    state = [0]*len(weights)
    coord = {w:j for j,w in enumerate(weights)}
    for w,_ in active:
        state[coord[w]] += 1
        if dp[tuple(state)][0] >= h:
            break
    else:
        return None
    order = []
    c = tuple(state)
    while c in parent:
        prev, j = parent[c]
        w = weights[j]
        order.append((w, by_weight[w][c[j]-1]))
        c = prev
    return order[::-1]

def solve(k,F):
    """Return (minimum event count, round word), or None on infeasibility."""
    n = len(F)
    assert k>=2 and n>=2 and min(F)>0
    X, = [i for i,f in enumerate(F) if f>n]
    a, h = F[X]-n, k-1
    if h*a > n-1:
        return None
    values = sorted([(min(a,n-f),i) for i,f in enumerate(F) if f<n], reverse=True)
    order = load_order(values,a,h)
    if order is None:
        return None
    rows = [[None]*n for _ in range(k)]
    for t in range(k):
        rows[t][t*a] = X
    r = col = 0
    for w,i in order:
        end = min(col+w, (r+1)*a)
        assert end>col and r<h
        for t in range(k):
            target = end if t<=r else col
            assert rows[t][target] is None
            rows[t][target] = i
        col = end
        if col == (r+1)*a:
            r += 1
    assert r==h
    fixed = sorted(set(range(n))-{X}-{i for w,i in order})
    for row in rows:
        free = [j for j,c in enumerate(row) if c is None]
        assert len(free)==len(fixed)
        for j,i in zip(free,fixed):
            row[j]=i
        assert sorted(row)==list(range(n))
    word = tuple(i for row in rows for i in row)
    last, affected, events = {}, set(), 0
    for pos,i in enumerate(word):
        if i in last:
            gap = pos-last[i]
            assert gap>=F[i]
            if gap<n:
                events += 1
                affected.add(i)
        last[i]=pos
    assert events==len(affected)==len(order)
    return events,word

def unrestricted(n,h,a,w):
    """Independent dynamic program over all words. No groups or row constraints.
    Return min events, min affected labels, count of event minimizers,
    count of round words among event minimizers. An infeasible count is zero.
    States remember each label's requirement, remaining visits, timer, and whether it
    has previously incurred an event. Identical states retain multiplicity.
    """
    k=h+1
    inf=n*k+1
    @lru_cache(None)
    def run(state):
        if not state:
            return 0,0,1,1
        rem=sum(x[1] for x in state)
        for f,r,t,used in state:
            # Even packing this label as early as possible must finish on time.
            if 1+max(0,t-max(n-f,0))+(r-1)*f>rem:
                return inf,inf,0,0
        # Used only for counting the round subset, never to exclude a word.
        boundary_ok = rem%n!=0 or all(r==rem//n for f,r,t,used in state)
        E=L=inf
        ways=rounds=0
        for i,row in enumerate(state):
            f,r,t,used=row
            if t>max(0,n-f) or (i and row==state[i-1]):
                continue
            mul=state.count(row)
            nxt=[(u,v,max(0,z-1),b) for j,(u,v,z,b) in enumerate(state) if i!=j]
            # For an eligible label, t>0 means the gap is strictly below n.
            event=int(t>0)
            if r>1:
                nxt.append((f,r-1,max(n,f)-1,used or event))
            e,l,c,b=run(tuple(sorted(nxt)))
            if not c:
                continue
            L=min(L,l+event*(1-used))
            score=e+event
            if score<E:
                E,ways,rounds=score,0,0
            if score==E:
                ways+=mul*c
                if boundary_ok:
                    rounds+=mul*b
        return E,L,ways,rounds
    ret=run(tuple(sorted((f,k,0,0) for f in [n+a]+[n-x for x in w])))
    run.cache_clear()
    return ret

def exact_chains(w,h,a,m):
    """Count ways to arrange exactly m chosen labels in ordered exact groups."""
    @lru_cache(None)
    def go(mask,t,left):
        if not t:
            return int(left==0)
        if left<t or mask.bit_count()<left:
            return 0
        sub=mask
        ways=0
        while sub:
            r=sub.bit_count()
            if r<=left and sum(x for i,x in enumerate(w) if sub>>i&1)==a:
                ways += factorial(r)*go(mask^sub,t-1,left-r)
            sub=(sub-1)&mask
        return ways
    value=go((1<<len(w))-1,h,m)
    go.cache_clear()
    return value

def verify(n,h,a,w,C):
    E,L,V,R=unrestricted(n,h,a,w)
    result=solve(h+1,[n+a]+[n-x for x in w])
    assert (result is not None)==bool(V), (n,h,a,w,E,L,V,R)
    if V:
        assert result[0]==E==L and R>0
    p=sum(g>0 for g in w)
    if p>=h*((a+1)//2):
        assert bool(V)==(sum(min(a,g) for g in w)>=h*a)
    C['yes' if V else 'no']+=1
    for m in range(1,n):
        if sum(w[-m:])==h*a and w[-m]>0:
            count=(n-h*a)*factorial(n-1-m)*exact_chains(w,h,a,m)
            assert (V if E<=m else 0)==count
            assert (R if E<=m else 0)==count
            C['positive' if count else 'zero']+=1
            C['words']+=count
            break
    return E,L,V,R

def independent_load(h,a,w):
    # A separate assignment DP. At a step every bin load is capped at a.
    states={(0,)*h}
    for i,x in enumerate(sorted(w,reverse=True),1):
        states={tuple(sorted(s[:j]+(min(a,c+x),)+s[j+1:]))
                for s in states for j,c in enumerate(s)}
        if (a,)*h in states:
            return i
    return None

def thirteen():
    """Labeled exact cover. For this control alone, the endpoint sum
    bound forces all ordinary gaps to be 11 or 13 and exactly six 11s.
    No block, permutation, chain or distinct-contributor test is used.
    """
    from collections import defaultdict
    from functools import lru_cache
    from itertools import product
    # X is forced at 0, 19, 38 by its two gaps of 19.
    taken=sum(1<<i for i in (0,19,38))
    reach=defaultdict(list)
    for kind in (0,1):
        for g1,g2 in product((11,13) if kind else (13,),repeat=2):
            for x in range(39-g1-g2):
                mask=(1<<x)|(1<<(x+g1))|(1<<(x+g1+g2))
                if not taken&mask:
                    reach[x].append((kind,mask,(g1==11)+(g2==11)))
    @lru_cache(None)
    def ways(left,small,big,e):
        if not left:
            return int(small==big==e==0)
        first=(left&-left).bit_length()-1
        total=0
        for kind,mask,cost in reach[first]:
            m=big if kind else small
            if m and cost<=e and left&mask==mask:
                total+=m*ways(left^mask,small-1+kind,big-kind,e-cost)
        return total
    result=ways(((1<<39)-1)^taken,6,6,6)
    ways.cache_clear()
    return result


def raw_words(n,k,a):
    """Place X first. Place every other named task in any k free slots."""
    from itertools import combinations
    def fill(i,free):
        if i==n-1:
            for p in free:
                W[p]=i
            yield tuple(W)
            return
        for subset in combinations(free,k):
            if i==0 and min(y-x for x,y in zip(subset,subset[1:]))<n+a:
                continue
            for p in subset:
                W[p]=i
            yield from fill(i+1,tuple(p for p in free if p not in subset))
    W=[None]*(n*k)
    yield from fill(0,tuple(range(n*k)))

def early_amounts(W,n,k):
    visits=[[] for i in range(n)]
    for p,i in enumerate(W):
        visits[i].append(p)
    assert len(W)==k*n and all(len(v)==k for v in visits)
    return [sorted((n-(q-p) for p,q in zip(v,v[1:]) if q-p<n),reverse=True)
            for v in visits]

def transport(W,n,k,a,stats):
    """Direct implementation of interval extraction and ordered round placement.
    Input: any word with the requisite counts and a strict label numbered 0.
    This procedure never calls the optimization solver.
    """
    h=k-1
    X=[p for p,i in enumerate(W) if i==0]
    assert len(X)==k and all(y-x>=n+a for x,y in zip(X,X[1:]))
    covers=[]
    for start in X[:-1]:
        region=W[start+1:start+n+a]
        assert len(region)==n+a-1 and 0 not in region
        degree=n-len(set(region))
        prev={}
        intervals=[]
        for v,i in enumerate(region,1):
            if i in prev:
                u=prev[i]
                left,right=max(1,v-n+1),min(a,u)
                if left<=right:
                    intervals.append((left,right,i))
            prev[i]=v
        colors=[[] for _ in range(degree)]
        reach=[0]*degree
        for l,r,i in sorted(intervals):
            j=reach.index(min(reach))
            if r<reach[j]:
                stats['contained']+=1
            reach[j]=max(reach[j],r)
            colors[j].append((l,r,i))
        for group in colors:
            assert all(any(l<=t<=r for l,r,i in group) for t in range(1,a+1))
            covers.append(group)
    # Mark one interval per task globally, even when its color is later discarded.
    used=set()
    survivors=[]
    for group in covers:
        keep=True
        ids=[i for l,r,i in group]
        if len(set(ids))<len(ids):
            stats['repeat_in_color']+=1
        for i in ids:
            if i in used:
                keep=False
            used.add(i)
        if keep:
            survivors.append(group)
    assert len(survivors)>=h
    columns={0:[t*a for t in range(k)]}
    for r,group in enumerate(survivors[:h],1):
        x=(r-1)*a
        for l,u,i in group:
            b=min(u-l+1,r*a-x)
            if b:
                assert i not in columns
                columns[i]=[x+b]*r+[x]*(k-r)
                x+=b
        assert x==r*a
    free=set(range(n))-{v[0] for v in columns.values()}
    assert all(free==set(range(n))-{v[t] for v in columns.values()} for t in range(k))
    for i in range(1,n):
        if i not in columns:
            columns[i]=[min(free)]*k
            free.remove(columns[i][0])
    out=[None]*len(W)
    for i,cols in columns.items():
        for t,c in enumerate(cols):
            assert 0<=c<n and out[n*t+c] is None
            out[n*t+c]=i
    assert None not in out and [p for p,i in enumerate(out) if i==0]==[t*(n+a) for t in range(k)]
    before=early_amounts(W,n,k)
    after=early_amounts(out,n,k)
    for old,new in zip(before,after):
        assert len(new)<=1 and (not new or (old and old[0]>=new[0]))
    return out

def direct_transport():
    from math import comb
    stats=Counter()
    for n in range(2,6):
        for k in range(2,(n if n<5 else 2)+1):
            for a in range(1,(n-1)//(k-1)+1):
                t=0
                for W in raw_words(n,k,a):
                    transport(W,n,k,a,stats)
                    t+=1
                expected=comb(n*k-(k-1)*(n+a-1),k)*factorial((n-1)*k)//factorial(k)**(n-1)
                assert t==expected
                stats['cases']+=1
                stats['words']+=t
    assert stats==Counter(cases=13,words=92715,contained=1158)
    print('Direct extraction',dict(stats),flush=True)
    return stats

def source_check():
    """Raw and shifted triples in the full index ranges for four small q."""
    from itertools import combinations
    valid=0
    tested=0
    for q in (2,4,6,8):
        J=range(1,1+q//2)
        u=q**6
        xs=([8*(2*u+i*q-k)+1 for i in J for k in J]+
            [8*(7*u+j*q*q+k)+2 for j in J for k in J]+
            [8*(10*u-j*q*q-i*q)-3 for i in J for j in J])
        T=8*19*u
        C=1+T+2*max(xs)
        bs=[x+C for x in xs]
        B=T+3*C
        m=len(xs)//3
        assert len(set(xs))==len(xs) and sum(xs)==m*T
        assert all(4*x<T for x in xs[:m]) and all(2*x>T for x in xs[-m:])
        assert len(set(bs))==len(bs) and all(b>=2 and 2*b<B<4*b for b in bs)
        good=0
        for i,j,k in combinations(range(len(xs)),3):
            tested+=1
            match=(xs[i]+xs[j]+xs[k]==T)
            assert match==(bs[i]+bs[j]+bs[k]==B)
            if match:
                assert i<m<=j<2*m<=k
                good+=1
        assert good==(q//2)**3
        valid+=good
    assert (tested,valid)==(20442,100)
    print('Triple checks',tested,'matching',valid,flush=True)
    return tested,valid


def named_controls():
    def check_word(s,req,k):
        n=len(req)
        W=tuple("XABCDEF".index(i) for i in s.replace(' ',''))
        visits=[[j for j,x in enumerate(W) if x==i] for i in range(n)]
        assert len(W)==k*n
        for f,v in zip(req,visits):
            assert len(v)==k and all(y-x>=f for x,y in zip(v,v[1:]))
        early=early_amounts(W,n,k)
        return W,(sum(map(len,early)),sum(bool(t) for t in early),
                  all(len(set(W[r:r+n]))==n for r in range(0,k*n,n)))
    for s,F,m in [('XFCBDEA FBCXDEA FBCADEX',(10,4,5,6,6,6,6),3),
                  ('XFDCEBA FCDXEBA FCDBEAX',(10,5,5,5,6,6,6),4)]:
        assert check_word(s,F,3)[1]==(m,m,True)
    F=(7,1,3,3,3)
    W,cost=check_word('XABCDAAXBCDBCDX',F,3)
    stats=Counter()
    out=transport(W,5,3,2,stats)
    assert stats['repeat_in_color']==1
    V,vcost=check_word('XBDAC BDXAC BDCAX',F,3)
    assert tuple(out)==V and vcost==(3,3,True)
    assert check_word('XAA BXA BBX',(4,1,1),3)[1]==(2,2,False)
    assert check_word('XABC AXBA CBXC ABCX',(5,3,3,3),4)[1]==(5,3,False)
    assert solve(4,[5,3,3,3])[0]==3
    assert check_word('XABC AXCB ACXB',(5,3,3,3),3)[1]==(3,2,True)
    assert check_word('XABC AXBC ABCX',(5,3,3,3),3)[1]==(3,3,True)
    print('Named controls passed, including repeated labels and the two budgets.',flush=True)



def effective_check(n,h,a,sl):
    """Search by distance and multiplicity only, with first-introduction symmetry
    within equal requirements. Do not impose any of the structural conclusions."""
    k=h+1
    req=[n+a]+[n-x for x in sl]
    T=n*k
    visits=[[] for i in req]
    path=[]
    counts=Counter()
    def inspect():
        v=visits[0]
        counts['words']+=1
        assert all(y-x==n+a for x,y in zip(v,v[1:]))
        L=sum(any(y-x<n for x,y in zip(ps,ps[1:])) for ps in visits[1:])
        assert L==sum(x>0 for x in sl)
        ok=[len(set(path[i:i+n]))==n for i in range(0,T,n)]
        assert ok[0] and ok[-1] and (k>=4 or all(ok))
        for i,g in enumerate(sl,1):
            in_blocks=[[p-x for p in visits[i] if x<p<x+n+a] for x in v[:-1]]
            assert all(in_blocks)
            if not g: assert [p//n for p in visits[i]]==list(range(k))
            if g:
                assert sum(map(len,in_blocks))==k
                [(u,w)]=[b for b in in_blocks if len(b)>1]
                assert u<=a and w>=n and w-u==n-g
        if not all(ok): counts['outside']+=1
    def dfs(p):
        if p==T:
            inspect()
            return
        moves=[]
        for i,(f,ps) in enumerate(zip(req,visits)):
            if len(ps)==k: continue
            # If the very earliest possible last visit misses the end, prune.
            first=max(p,ps[-1]+f) if ps else p
            if first+(k-len(ps)-1)*f>=T: return
            if first>p: continue
            if not ps and i>0 and req[i-1]==f and not visits[i-1]: continue
            moves.append(i)
        for i in moves:
            visits[i].append(p)
            path.append(i)
            dfs(p+1)
            path.pop()
            visits[i].pop()
    dfs(0)
    return counts

def budget_tests(limit=6):
    total=Counter()
    found=[]
    for n in range(2,limit+1):
        group=Counter()
        for h in range(1,n):
            for a in range(1,(n-1)//h+1):
                for sl in combinations_with_replacement(range(h*a+1),n-1):
                    if sum(sl)!=h*a: continue
                    group['profiles']+=1
                    count=effective_check(n,h,a,sl)
                    if count['outside'] and sl[0]==0:
                        found.append((n,h,a,sl,count['words'],count['outside']))
                    group.update(count)
        total.update(group)
        print('Effective slack test',n,dict(group),flush=True)
    print('Effective slack totals',dict(total),flush=True)
    if limit==6:
        assert found==[(6,4,1,(0,1,1,1,1),640,128)]
        print('Non-round profiles with a zero effective slack',found,flush=True)
    return total


def predicted(n,h,a):
    return h>=3 and max(h+2,h*a+1)<=n<=(2*h-1)*a-1

def build(n,h,a):
    """X=0, A=1, B_j=j, Z=h. Columns in the proof start at 1."""
    assert predicted(n,h,a)
    x=min(a,n-h*a)
    q=x+h*a
    z=max(q,n-a+1)
    assert 1<=x<=a and q<=z<=n and z-q<=(h-3)*a
    def c(j): return x+j*a
    req=[n+a]+[n-a]*h+[n-1]*(n-h-1)
    first=[None]*(n+1)  # dummy slot at 0
    for j in range(h): first[c(j)]=j
    first[n]=h
    rest=iter(range(h+1,n))
    for p in range(1,n+1):
        if first[p] is None: first[p]=next(rest)
    assert sorted(first[1:])==list(range(n))
    second=first.copy()
    second[x],second[c(1)],second[n]=1,0,1
    third=second.copy()
    third[c(1)],third[c(2)]=2,0
    if x>1: third[x]=second[1]
    if z<n: third[n]=second[z]
    third[1]=third[z]=h
    W=[first,second,third]
    b=z
    for r in range(4,h+1):
        row=W[-1].copy()
        row[1]=1
        row[c(r-2)],row[c(r-1)]=r-1,0
        next_b=max(q,b-a)
        if next_b<b:
            assert row[next_b]>h and row[b]==h
            row[b],row[next_b]=row[next_b],row[b]
        W.append(row)
        b=next_b
    assert b==q and W[-1][q]==h
    final=W[-1].copy()
    final[1]=1
    final[c(h-1)],final[q]=h,0
    W.append(final)
    # Optimal rounds by Theorem 1. Same requirements, first X column x.
    # Start Z at q, moving the filler there into column n if necessary.
    base=first.copy()
    base[n],base[q]=base[q],base[n]
    R=[base]
    for j in range(1,h+1):
        row=R[-1].copy()
        row[c(j-1)],row[c(j)]=row[c(j)],row[c(j-1)]
        R.append(row)
    U=[]
    for j in range(h+1):
        row=first.copy()
        row.remove(0)
        row.insert(c(j)+int(a==1 and j==h),0)
        U.append(row)
    return req,[[row[1:] for row in word] for word in (W,R,U)]

def inspect(word,req,k,h,a):
    """Uses only literal word positions, requirements and the two costs."""
    n=len(req)
    assert len(word)==k and all(len(row)==n for row in word)
    P=[[] for _ in req]
    for i,x in enumerate(y for row in word for y in row):
        assert 0<=x<n
        P[x].append(i)
    assert sum(sorted((n-f for f in req[1:]),reverse=True)[:h])==h*a
    assert req[0]==n+a and 1<=h<=n-2
    E=L=0
    for f,p in zip(req,P):
        assert len(p)==k and 1<=f<=n*k
        gs=[v-u for u,v in zip(p,p[1:])]
        assert min(gs)>=f
        # Sweep all windows of f slots, using differences of interval counts.
        if n<=18:
            v=[0]*(n*k+1)
            for y in p:
                v[max(0,y-f+1)]+=1
                v[y+1]-=1
            live=0
            for d in v[:n*k-f+1]:
                live+=d
                assert live<=1
        E+=sum(t<n for t in gs)
        L+=int(min(gs)<n)
    return E,L,tuple(i for i,r in enumerate(word,1) if len(set(r))<n)

def test_case(n,h,a):
    req,(W,R,U)=build(n,h,a)
    x=min(a,n-h*a)
    q=x+h*a
    z=max(q,n-a+1)
    ans=[inspect(w,req,h+1,h,a) for w in (W,R,U)]
    expected=h+2+(z-q+a-1)//a
    assert ans==[(expected,h,(2,3)),(h,h,()),(max(h*a,h+1),)*2+(() ,)]
    return W,ans

def run_range():
    tally=Counter()
    for h in range(3,21):
        for a in range(1,13):
            for n in range(max(h+2,h*a+1),(2*h-1)*a):
                test_case(n,h,a)
                tally['instances']+=1
                tally['words']+=3
                if n<=18: tally['window_words']+=3
                if n==(2*h-1)*a-1: tally['upper']+=1
                if n==max(h+2,h*a+1): tally['lower']+=1
    assert tally==Counter(instances=14508,words=43524,window_words=303,lower=215,upper=215)
    print('Direct construction tests',dict(tally),flush=True)
    for h in range(3,51):
        for n in range(h+2,10*h+1):
            ok=any(predicted(n,h,a) for a in range(1,(n-1)//h+1))
            assert ok==(n not in (2*h-1,2*h))
    for n,h,a in [(4,3,1),(5,3,1),(6,4,1),(7,4,1),(8,4,1),(9,4,2),
                  (9,3,2),(10,3,3),(13,4,2),(19,5,2),(21,6,2),(11,6,1)]:
        if not predicted(n,h,a): continue
        W,ans=test_case(n,h,a)
        print('n,h,a',n,h,a,ans,' '.join(''.join('XABCDEFGHIJKLMNOPQRSTUVWXYZ'[i] for i in r) for r in W))
    print('Range checks PASS')


# Existential search by raw slot order. Use no X position, permutation,
# block, endpoint or n-range constraints except the initial span test.

def can_fail(n,h,a,slacks):
    k=h+1
    size=n*k
    # Each state tuple gives the requirement, visits left, time to wait
    # at this slot and whether that task already occurs in this row.
    @lru_cache(None)
    def visit(p,state,bad):
        if not state: return bad
        deadlines=[]
        for f,m,w,seen in state:
            last=size-1-(m-1)*f
            if p+w>last: return False
            deadlines.append(last)
        if any(p+j>d for j,d in enumerate(sorted(deadlines))): return False
        reset=(p+1)%n==0
        for idx,(f,m,w,seen) in enumerate(state):
            if w or (idx and state[idx-1]==state[idx]): continue
            nxt=[(g,v,max(0,u-1),b and not reset)
                 for j,(g,v,u,b) in enumerate(state) if j!=idx]
            if m>1: nxt.append((f,m-1,f-1,not reset))
            if visit(p+1,tuple(sorted(nxt)),bad or seen): return True
        return False
    start=tuple(sorted((f,k,0,False) for f in [n+a]+[n-g for g in slacks]))
    answer=visit(0,start,False)
    visit.cache_clear()
    return answer

def parts(total,cap,length):
    if total==0:
        yield (0,)*length
        return
    if not length or total>cap*length: return
    for g in range(1,min(total,cap)+1):
        for tail in parts(total-g,g,length-1):
            yield (g,)+tail

def probe(n,h,a):
    # Enumerate all sorted length n-1 profiles of sum ha with at least
    # one zero by appending one zero to every partition in n-2 positions.
    count=hits=0
    for sl in parts(h*a,n-1,n-2):
        count+=1
        hits+=int(can_fail(n,h,a,sl+(0,)))
    assert bool(hits)==predicted(n,h,a)
    return count,hits

def small_cases():
    cases=[(n,h,a) for n in range(3,9) for h in range(1,n-1)
           for a in range(1,(n-1)//h+1)]
    cases += [(9,3,2),(10,3,2),(9,4,2),(9,4,1)]
    return cases

def small_search():
    totals=Counter()
    for n,h,a in small_cases():
        c,d=probe(n,h,a)
        totals.update(triples=1,profiles=c,failing_profiles=d,positive_triples=int(d>0))
    assert totals==Counter(triples=54,profiles=276,failing_profiles=16,positive_triples=8)
    print('Exhaustive range comparison',dict(totals),flush=True)

def outside_sat(n,h,a,sl):
    """Optional profile check. Uses the structural part of 2B before (R).
    Positions in the word are zero-based, local positions are one-based.
    The formula never uses the inequality (R) or the construction.
    """
    from pysat.solvers import Solver
    from pysat.card import CardEnc,EncType
    from pysat.formula import IDPool
    g=[s for s in sl if s]
    m=len(g)
    assert len(sl)==n-1 and sum(sl)==h*a and m<=n-2
    # Every affected task has a full interval inside [1,a].
    if max(g)>a: return None
    for x in range(n-h*a):
        ids=IDPool()
        clauses=[]
        def one(seq):
            seq=list(seq)
            clauses.append(seq)
            if len(seq)>1:
                clauses.extend(CardEnc.atmost(seq,1,vpool=ids,encoding=EncType.seqcounter).clauses)
        fixed=[x+r*(n+a) for r in range(h+1)]
        slot=[[] for _ in range(n*(h+1))]
        flags=[]
        def put(pos,label,v):
            slot[pos].append((label,v))
        covers=[[[] for y in range(a)] for r in range(h)]
        previous={}
        for i,s in enumerate(g,1):
            # A chosen pair puts its first visit at u and its second at u+n-s.
            doubles=[{u:ids.id(('double',i,r,u)) for u in range(s,a+1)} for r in range(h)]
            one(v for d in doubles for v in d.values())
            # Equal slack tasks can be named in double-block order
            # (break within-block ties by the first position).
            choices=[v for d in doubles for v in d.values()]
            if s in previous:
                for z,v in enumerate(choices):
                    clauses.append([-v]+previous[s][:z])
            previous[s]=choices
            # With total slack ha the intervals of pairs partition
            # the a starts in each block (full length and total ha).
            for r,d in enumerate(doubles):
                for u,v in d.items():
                    for y in range(u-s,u):
                        covers[r][y].append(v)
            starts=[]
            for r in range(h):
                first={p:ids.id(('first',i,r,p)) for p in range(1,n+a)}
                starts.append(first)
                one(first.values())
                for p,v in first.items(): put(fixed[r]+p,i,v)
                for u,d in doubles[r].items():
                    clauses.append([-d, first[u]])
                    put(fixed[r]+u+n-s,i,d)
                # A crossing of a reference row boundary witnesses a failure.
                # No direction of crossing or particular pair of tasks is assumed.
                cut=n-1-x-r*a
                for t in range(h):
                    if t==r: continue
                    bad=ids.id(('shift',i,r,t))
                    flags.append(bad)
                    clauses.append([-bad,*doubles[t].values()])
                    clauses.append([-bad]+[v for p,v in first.items() if (p<=cut)==(t<r)])
            for r in range(h-1):
                ends=list(starts[r].items())+[(u+n-s,d) for u,d in doubles[r].items()]
                for p,v in ends:
                    if p-a-s>1:
                        clauses.append([-v]+[w for q,w in starts[r+1].items() if q>=p-a-s])
        for group in covers:
            for choices in group: one(choices)
        clauses.append(flags)
        # All zero-slack tasks occur once per row. Sorting their columns
        # in every row preserves nondecreasing trajectories by rank.
        inactive=n-1-m
        prev=None
        for r in range(h+1):
            row=[]
            for j in range(inactive):
                cols={c:ids.id(('inactive',r,j,c)) for c in range(j,n-inactive+j+1)
                      if r*n+c!=fixed[r]}
                one(cols.values())
                for c,v in cols.items():
                    put(r*n+c,m+1+j,v)
                    if j: clauses.append([-v]+[w for q,w in row[-1].items() if q<c])
                    if r: clauses.append([-v]+[w for q,w in prev[j].items() if q<=c])
                row.append(cols)
            prev=row
        for pos,choices in enumerate(slot):
            if pos in fixed: assert not choices
            else: one(v for _,v in choices)
        with Solver(name='cadical195',bootstrap_with=clauses) as solver:
            if not solver.solve(): continue
            model=set(solver.get_model())
        word=[0]*len(slot)
        for pos,choices in enumerate(slot):
            if pos not in fixed:
                word[pos],=[i for i,v in choices if v in model]
        # Recheck each positive answer using only its literal word.
        assert any(len(set(word[r:r+n]))<n for r in range(0,len(word),n))
        for i,f in enumerate([n+a]+[n-s for s in g]+[n]*inactive):
            P=[j for j,y in enumerate(word) if y==i]
            assert len(P)==h+1 and min(v-u for u,v in zip(P,P[1:]))>=f
        return word
    return None

def scan_case(n,h,a):
    hits=[]
    count=0
    for sl in parts(h*a,n-1,n-2):
        count+=1
        if outside_sat(n,h,a,sl+(0,)) is not None:
            hits.append(tuple(x for x in sl if x))
    print('SAT',n,h,a,'profiles',count,'with failures',len(hits),hits,flush=True)
    return count,len(hits)

def optional_profile_checks():
    """Run with the argument sat. Requires the separate python-sat package."""
    from pysat import __version__
    print('python-sat',__version__,'using CaDiCaL 1.9.5')
    # Compare on each exact same profile, not just aggregate counts.
    done=0
    hits=0
    for n,h,a in small_cases():
        for sl in parts(h*a,n-1,n-2):
            g=sl+(0,)
            sat=outside_sat(n,h,a,g) is not None
            assert sat==can_fail(n,h,a,g),(n,h,a,g)
            done+=1
            hits+=sat
    assert (done,hits)==(276,16)
    print('Slot search and conditional SAT agree on all',done,'profiles')
    for spec,expected in [((11,3,2),(11,0)), ((12,3,2),(11,0)),
                          ((11,5,2),(41,5)), ((13,4,2),(22,3)),
                          ((14,4,2),(22,0)), ((14,3,3),(30,3)),
                          ((15,3,3),(30,0)), ((15,4,3),(77,14)),
                          ((21,4,3),(77,0))]:
        assert scan_case(*spec)==expected
    print('Optional profile checks PASS')


def printed_schedules():
    _,trio=build(7,3,2)
    show=lambda w: ' '.join(''.join('XABCDEF'[x] for x in row) for row in w)
    assert [show(w) for w in trio]==[
        'XDAEBFC ADXEBFA CDBEXFC ADBECFX',
        'XDAEBFC ADXEBFC ADBEXFC ADBECFX',
        'XDAEBFC DAXEBFC DAEBXFC DAEBFCX']
    print('All three printed schedules match the construction.',flush=True)


def check():
    named_controls()
    printed_schedules()
    small_search()
    run_range()
    assert budget_tests(6)==Counter(profiles=83,words=16669,outside=11732)
    c=effective_check(7,3,2,(0,0,0,2,2,2))
    assert c==Counter(words=32,outside=16)
    print('Seven-task effective profile',dict(c),flush=True)
    direct_transport()
    source_check()
    # There are ten unordered splits of six labeled items into triples.
    assert thirteen()==10*factorial(2)*6**2*factorial(6)==518400
    print('13 tasks, endpoint bound plus exact cover: 518400',flush=True)
    examples=[((1,1,1,1,2,3),(3,3,96,96)),((1,1,1,2,2,2),(4,4,864,864))]
    for w,expected in examples:
        assert verify(7,2,3,w,Counter())==expected
    assert verify(3,2,1,(2,2),Counter())==(2,2,10,8)
    assert solve(3,[6,1,1]) is None  # span fails
    print('Seven-task examples and two boundary controls passed.',flush=True)
    summary=Counter()
    for n in range(2,8):
        for h in range(1,n):
            for a in range(1,(n-1)//h+1):
                for w in combinations_with_replacement(range(n),n-1):
                    r=solve(h+1,[n+a]+[n-x for x in w])
                    m=independent_load(h,a,w)
                    assert (None if r is None else r[0])==m
                    summary['yes' if r else 'no']+=1
    assert summary==Counter(yes=14847,no=1289)
    print('Group algorithms and constructed words',dict(summary),flush=True)
    total=Counter()
    for n in range(2,6):
        C=Counter()
        for h in range(1,n):
            for a in range(1,(n-1)//h+1):
                for w in combinations_with_replacement(range(n),n-1):
                    verify(n,h,a,w,C)
        print('Unrestricted n =',n,dict(C),flush=True)
        total.update(C)
    assert total==Counter(yes=573,no=107,positive=139,zero=138,words=2191)
    print('Unrestricted totals',dict(total),flush=True)
    print('PASS')

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Run without -O')
    if len(argv)==1:
        check()
    elif argv[1:]==['sat']:
        optional_profile_checks()
    else:
        assert argv[1]=='solve' and len(argv)>4
        k,*F=map(int,argv[2:])
        result=solve(k,F)
        if result is None:
            print('Infeasible')
        else:
            m,word=result
            print('Minimum events and minimum affected tasks',m)
            for r in range(k):
                print(*(i+1 for i in word[r*len(F):(r+1)*len(F)]))
