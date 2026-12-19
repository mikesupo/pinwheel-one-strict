#set document(title:"One extra recovery requirement in finite pinwheel covering",author:"Michael S. Moniz")
#let ink=rgb("122E40")
#let teal=rgb("006B64")
#let pale=rgb("EBF5F3")
#let mid=rgb("455F6D")
#let sep=rgb("C9D8D9")
#let sans="IBM Plex Sans"
#let mono="DejaVu Sans Mono"
#let tag(s,sz:8.4pt,col:teal)=text(font:sans,size:sz,weight:650,fill:col,tracking:.56pt,s)
#let minor(s)=block(above:11pt,below:5pt)[#text(font:sans,size:13pt,fill:teal,weight:600,s)]
#let major(s)=block(above:16pt,below:12pt)[#text(font:sans,size:17pt,fill:ink,weight:650,s)]
#let lead(s)=text(fill:teal,weight:"bold",s)
#let theorem(s)=block(width:100%,fill:pale,inset:(y:9pt,x:12pt),stroke:(left:1.8pt+teal),above:10pt,below:10pt,s)
#let example(s)=block(width:100%,fill:rgb("F2F6F8"),inset:(y:7pt,x:8pt),above:6pt,below:6pt)[#align(center)[#text(font:mono, size:10.3pt,weight:600,s)]]
#let endmark=box(width:6pt,height:6pt,fill:teal)
#let eq(s,num:none)=block(above:9pt,below:9pt,width:100%)[#grid(columns:(24pt,1fr,24pt),align:(left,center+horizon,right+horizon),[],[ #text(size:12pt,fill:ink,s) ], [#if num!=none {text(font:sans,size:9pt,fill:mid,num)}])]
#let rowtable(n,..items)=block(above:7pt,below:7pt)[#set text(size:10.4pt)
#table(columns:n,stroke:(x:none,y:0.4pt+sep),fill:(x,y)=>if y==0 {pale},inset:(y:4.5pt,x:6pt),align:horizon+center,..items.pos())]
#set page(paper:"us-letter",margin:(x:56pt,top:56pt,bottom:56pt),header:[
#tag[S.A.I.L.   /   MATHEMATICS] #h(1fr) #tag(col:mid)[FINITE PINWHEEL COVERING    /    PAPER II]
#v(5pt)
#line(length:100%,stroke:0.7pt+sep)
],footer:[
#line(length:100%,stroke:0.7pt+sep)
#v(3pt)
#tag(sz:8pt,col:mid)[MICHAEL S. MONIZ    /    PREPRINT    /    v1.0] #h(1fr) #tag(sz:8pt)[18 DEC 2026    /    #context counter(page).display("1 / 1",both:true)]
])
#set text(font:"Libertinus Serif",size:12.1pt,fill:ink)
#set par(leading:.56em,spacing:.96em,justify:true)
#show math.equation: set text(font:"New Computer Modern Math")


#text(size:26pt,weight:"bold")[One extra recovery requirement \ in finite pinwheel covering]
#v(9pt)
#text(font:sans,size:12pt,weight:600)[Michael S. Moniz] #h(9pt) #text(font:sans,size:10.5pt,fill:mid)[Solo Artificial Intelligence Laboratory]
#v(4pt)
#text(font:sans,size:9.2pt,fill:teal)[#link("https://orcid.org/0009-0002-7869-5183")[ORCID  0009-0002-7869-5183]] #h(1fr) #tag(sz:8.2pt,col:mid)[PREPRINT    /    NO EXTERNAL PEER REVIEW]
#v(4pt)

#minor[Summary]

Suppose one task must wait longer than a full round between visits. How many other tasks must ever return early to make room for it?

Every feasible instance has an optimal schedule in which each affected task returns early just once. Even if we allow arbitrary schedules, the minimum number of early returns equals the minimum number of affected tasks. A single schedule in rounds attains both minima.

When the number of visits $k$ is part of the input, deciding whether a given number of early returns suffices is strongly NP-complete, even with a valid starting schedule and every ordinary task allowed to return early. For each fixed $k$ this decision is polynomial.

Under a tight slack condition, a limit on early returns forces every word meeting it into rounds. We count these words exactly and prove a counting hardness result. Limiting only the number of affected tasks forces rounds for two and three visits under the same condition. For $k≥4$ and a limit below the number of ordinary tasks, we determine exactly which task counts $n$ allow a feasible schedule within the limit that repeats a task in a row. The same instance always admits a schedule in rounds within the limit. When the extra requirement may vary, these counts are all $n≥k+1$ except $2 k-3$ and $2 k-2$.

The two objectives agree because the slacks of ordinary tasks can be divided into disjoint groups, one for each return of the exceptional task. This links the scheduling problem with bin covering [2] and machine covering [3]. The results concern exactly one task requiring more than $n$ slots between visits. The unrestricted three-visit question remains open in this work.

#major[1   A pair of seven-task examples]

We use the finite model of [1, Definition 2]. There are $n ≥ 2$ named tasks, one per slot, each with exactly $k ≥ 2$ visits in a word of length $k n$. For $1 ≤ f_i ≤ k n$ every $f_i$ consecutive slots may contain at most one visit to $i$. Equivalently its consecutive visits are at least $f_i$ positions apart. A closer pair would fit in a window of that length, shifting the window inward at either boundary. There is no wraparound. We use the rounds convention of [5]. A round word contains each task once in each of the $k$ consecutive rows of $n$ slots, beginning with slot 1. Equal requirements leave tasks distinct.

Exactly one task $X$ has $f_X = n+a$, where $a ≥ 1$. Call the other tasks ordinary. Each has $f_i ≤ n$ and slack $g_i = n-f_i$. Put $h = k-1 ≥ 1$. An early return is a gap below $n$ between consecutive visits. It must still meet the task’s own requirement. Let $E$ count early returns and $L$ count distinct tasks having at least one early return. At distance $d$ the amount of an early return is $n-d$. We optimize over and count only feasible words.

#pagebreak()

Take $n = 7$, $k = 3$, $f_X = 10$. Compare the following ordinary requirements.

#rowtable((0.7fr,1.85fr,1.5fr,0.75fr,0.75fr),
[#tag(sz:8pt)[CASE]], [#tag(sz:8pt)[REQUIREMENTS A–F]], [#tag(sz:8pt)[SLACKS]], [#tag(sz:8pt)[MIN E]], [#tag(sz:8pt)[MIN L]],
[I], [4  5  6  6  6  6], [3  2  1  1  1  1], [3], [3],
[II], [5  5  5  6  6  6], [2  2  2  1  1  1], [4], [4]
)

Both cases have nine units of total slack. Both admit rounds.

#rowtable((1fr,1fr,),
[#tag(sz:8pt)[I]], [#tag(sz:8pt)[II]],
[#text(font:mono)[X F C B D E A]], [#text(font:mono)[X F D C E B A]],
[#text(font:mono)[F B C X D E A]], [#text(font:mono)[F C D X E B A]],
[#text(font:mono)[F B C A D E X]], [#text(font:mono)[F C D B E A X]]
)

Each of $X$’s two returns needs three units. In case I a single task covers one return and two tasks cover the other. In case II every return needs at least two contributors. The proof below explains why allowing arbitrary words cannot improve the second answer.

#major[2   The extraction theorem]

A group is a set of ordinary tasks of total slack at least $a$. A cover is a collection of $h$ pairwise disjoint groups. Some tasks may be unused. Let $M$ be the smallest possible total number of tasks used in a cover.

#theorem[

#lead[Theorem 1.] Feasibility is equivalent to $h a ≤ n-1$ and existence of a cover. In a feasible instance,

#eq[$ min E=min L=M, $]

where either minimum can be taken over all words or only over rounds. A single round word realizes both minima. More strongly, from any feasible word one can construct rounds in which each ordinary task has all gaps $n$ except possibly one. If its new exceptional gap is $n-b$, the original word had a gap at most $n-b$ for that same task.

]

#lead[Proof.] The $h$ gaps of $X$ span at least $h(n+a)$ of the $k n-1$ available steps, giving the bound $h a ≤ n-1$.

#lead[Extracting groups.] Between each consecutive pair of $X$ visits take the first $n+a-1$ intervening slots. The $h$ selected blocks are disjoint. The selected blocks need not align with rows. In each of them consider all $n$-slot windows, indexed by local starts 1 through $a$. If $M_r$ ordinary tasks are absent from block $r$, a window there has at most $n-1-M_r$ distinct labels. It contains at least $1+M_r$ pairs of consecutive visits to the same label, since a label present $t$ times contributes $t-1$ pairs for $t>0$. A pair consecutive within a window is consecutive in the entire word, since the window contains every slot between the two visits.

For a consecutive pair at local positions $u<v$ its window starts form

#eq[$ [v-n+1,u] inter [1,a]. $]

Keep the nonempty intervals, regarding different pairs as different objects. Every retained pair records an actual early return by its task $i$. Its interval has length in integer points at most $n-(v-u)$, which in turn is at most $g_i$.

#pagebreak()

#minor[Splitting the interval covers]

An $L'$-fold cover of  $1,⋯,a$ by integer intervals splits into $L'$ covers using each interval once. Process intervals by nondecreasing left endpoint. Give the next interval $[l,r]$ to a color whose reach $R$ is least, initially zero for each color. Update that reach to $max(R,r)$. The multiset of reaches consists of the $L'$ largest right endpoints seen, padded with zeros if necessary. Indeed an endpoint larger than the minimum replaces one copy of that minimum. A smaller endpoint changes nothing. Fix a point $t$ and stop after all intervals starting at or before $t$ have been processed. At least $L'$ of their right endpoints reach $t$, so every color has an interval containing $t$. This holds independently for each point $t$.

Use $L'=1+M_r$ in block $r$. We obtain $h+sum_r M_r$ covers of the starts. A task $i$ missing from $m_i$ blocks has at most $k$ visits in the $h-m_i$ blocks containing it. Thus it supplies at most $k-(h-m_i) = 1+m_i$ consecutive pairs within blocks. Mark just one interval of each represented task. Discard every color class containing an unmarked interval. At most $sum_i m_i=sum_r M_r$ classes are discarded, even when a label repeats within a single class. Markings are global and are never reassigned. A class with several unmarked intervals is discarded just once. At least $h$ classes survive.

Keep any $h$ surviving classes. Each covers all $a$ starts, and no task is used twice across them. Their tasks form the required groups. A class need not come from the block with the same index as its new group. All targets are equal. The selected tasks came from actual early returns, so $M ≤ L ≤ E$ in the original word. For each surviving class the interval lengths sum to at least $a$, since their union contains every integer start. Each length is at most the early amount of its particular occurrence pair.

#lead[Constructing rounds.] In each group choose integer contributions summing to $a$, bounded by the respective slacks. For the stronger assertion use the retained interval lengths as upper bounds. To do this, take as much as possible from each upper bound in turn until the total reaches $a$. Delete zero contributors. For group $r$, use its positive contributions as successive increments of the marked columns

#eq[$ u_0=1+(r-1)a < u_1 < dots.h < u_ℓ=1+r a. $]

$X$ uses column $1+(t-1) a$ in row $t$. Contributor $j$ of group $r$ uses $u_j$ through row $r$ and $u_(j-1)$ thereafter. It returns early only at that transition. The successive groups share just their joining endpoints. In row $t$ the earlier groups fill the marked columns left of $X$ and the groups $r ≥ t$ fill those to its right. Assign the other tasks to fixed unmarked columns. This gives permutations meeting every requirement. Starting with $M$ tasks gives $E=L≤M$. The earlier lower bound forces equality. For a cover extracted from the original word, every retained contribution is bounded by an actual early amount of the same task. This proves the stronger assertion too. #h(1fr)#endmark

#pagebreak()

#lead[Example of a repeated label.] Take $n=5$, $k=3$ and requirements $(X,A,B,C,D)=(7,1,3,3,3)$. Consider the word

#example[X#h(10pt)ABCDAA#h(10pt)X#h(10pt)BCDBCD#h(10pt)X.]

The selected blocks here are the six slots on either side of the middle $X$. In #text(font:mono,size:9pt)[ABCDAA] the two consecutive pairs of A cover starts 1 and 2 separately. They belong to the only color. One is unmarked, so the entire color is discarded. In #text(font:mono,size:9pt)[BCDBCD] the two remaining colors are C alone and B together with $D$. The tasks in these two colors suffice. One resulting round word is

#example[XBDAC#h(10pt)BDXAC#h(10pt)BDCAX.]

#lead[Corollary.] The same construction never increases a cost that is nondecreasing in each coordinate of each ordinary task’s list of early-return amounts, padded with zeros to length $h$ and sorted in decreasing order. It need not preserve the particular transition where an early return occurs. Time-dependent penalties are outside this assertion.

For fixed positive requirements under the distance convention, the maximum feasible $k$, counting $k=1$ as feasible since there is no repeat, equals

#eq[$ 1+min(floor((n-1)/a), "BC"(g,a)), $]

where $"BC"$ is the maximum number of disjoint groups reaching $a$, the bin covering objective [2]. For fixed $k≥2$ the largest allowable extra requirement $a$ of $X$, allowing $a=0$, equals

#eq[$ min(floor((n-1)/h),"MC"(g,h)), $]

where $"MC"$ is the largest minimum bin load attainable by assigning the slacks to $h$ identical machines [3]. Empty machines are allowed.

#major[3A   When a limit on early returns forces rounds]

Order the raw slacks $g_1 ≥ ⋯ ≥ g_(n-1)$, retaining task identities. Fix $1 ≤ m ≤ n-1$ with $g_m > 0$. Assume $h a ≤ n-1$ and

#eq(num:"(1)")[$ g_1+ dots.h + g_m=h a. $]

Use the raw slacks in (1), even when a slack exceeds $a$. Call $a$ feasible word affordable if $E ≤ m$. A tie at the cutoff leaves all labels with that slack eligible.

#pagebreak()

#theorem[

#lead[Theorem 2.] Every affordable word is a round word. It has $E=L=m$. Exactly $m$ ordinary tasks return early, each once and by its full slack. The others remain in fixed columns. $X$ moves right by exactly $a$ each time.

]

#lead[Proof.] Theorem 1 extracts $h$ groups using at most $L$ tasks. Any fewer than $m$ have total slack below $h a$ by (1) and $g_m>0$. Thus $E=L=m$, and the affected tasks have total slack exactly $h a$. Each has one event.

Write $"first"(i)$ and $"last"(i)$ for the endpoints of $i$. By inequality (1) in the proof of [1, Theorem 22, Section 5.1],

#eq[$ sum_i ("last"(i)-"first"(i)) ≤ h n^2. $]

The first visits occupy $n$ distinct positions and so do the last visits. Equality requires the first visits to occupy the first $n$ slots and the last visits to occupy the final $n$ slots, since these are the unique extremal position sets. There are $h n$ consecutive-visit gaps. Compared with a baseline $n$ per gap, $X$ contributes at least $h a$ extra. The $m$ events remove at most $h a$. Every other gap contributes a nonnegative excess. Thus equality is forced everywhere. $X$ has all gaps $n+a$, every event uses its full slack, and all other gaps are $n$.

Subtract $(t-1) n$ from each task’s $t$-th visit position. For $X$ these adjusted positions increase. For all other tasks they never increase. The first and last adjusted positions are both in $[1,n]$. Hence every intermediate adjusted position also lies there. This proves rounds. #h(1fr)#endmark

#lead[Exact count.] Let $P_m$ consist of all ordered $h$-tuples $(G_1,⋯,G_h)$ of disjoint groups of positive-slack tasks using exactly $m$ tasks, each group having total slack exactly $a$. Counting tasks with equal requirements as distinct labels, the number of affordable words is

#eq(num:"(2)")[$ (n-h a) (n-1-m)! sum_(P_m) product_(r=1)^h abs(G_r)! . $]

Indeed, at each transition the old-to-new column permutation has a single nontrivial cycle. Every nontrivial cycle must contain a rightward move, and only $X$ can move right. If $X$ moves from $x$ to $x+a$, the rest of the cycle therefore runs strictly downward from $x+a$ to $x$. Its successive drops are the full slacks of that transition’s group. Specifying their order fixes the columns. Consecutive transitions have adjacent column intervals sharing just an endpoint. The construction in Theorem 1, translated to any of $n-h a$ starting columns, realizes every choice. Across all groups there are exactly $m+1$ distinct marked columns, since each of the $m$ positive drops adds one column to the increasing chain. Each row uses all $m+1$ of them. The $n-1-m$ stationary labels therefore occupy a common complement, in arbitrary order. Conversely the initial $X$ column fixes the translation, each downward move identifies its group, and the decreasing old columns identify the internal order of that group. The first row also identifies every stationary assignment. This is a bijection, including when slacks tie. The empty sum in (2) gives zero if no grouping exists.

#pagebreak()

#lead[The hypotheses matter.] For $n=k=3$, requirements $(X,A,B)=(4,1,1)$, the word

#example[X A A#h(10pt) B X A#h(10pt) B B X]

is event-optimal with $E=2$ and fails rounds. Each of the two groups must be nonempty. Here the top two slacks total 4, while $h a=2$. Taking $m=1$ does satisfy (1), but (2) then gives zero since one task cannot supply two disjoint nonempty groups.

Even with (1), a budget on $L$ alone need not force rounds. For $n=k=4$ and requirements $(X,A,B,C)=(5,3,3,3)$, let $m=3$. All three slacks are one, so their sum is $h a=3$. Here $m=n-1$, so every feasible word meets the label limit. The word

#example[XABC#h(10pt)AXBA#h(10pt)CBXC#h(10pt)ABCX]

has $L=3$ and $E=5$. The gaps of A, B and C are respectively (3,3,5), (4,3,4) and (5,3,3). The second row repeats A and the third repeats C. Thus the equality of the two optimal values in Theorem 1 does not imply that they have the same minimizing words. Indeed, three nonempty groups are necessary here, and the three unit slacks suffice. Hence the minimum of each objective is three.

#major[3B   What a limit on affected tasks forces]

Keep (1), $g_m>0$ and $h a≤n-1$. Now impose $L≤m$, with no bound on $E$. For example, at $n=4$, $k=3$, requirements $(5,3,3,3)$ and $m=2$, the round word #text(font:mono,size:9pt)[XABC AXCB ACXB] has $L=2$ and $E=3$. The word #text(font:mono,size:9pt)[XABC AXBC ABCX] has $L=3$. Thus the limit on $L$ excludes some feasible words.

#theorem[

#lead[Theorem 2B.] Under (1), $g_m>0$ and $h a≤n-1$, every feasible word with $L≤m$ starts and ends with permutations of the $n$ tasks. All $X$ gaps equal $n+a$. For $k=2$ or 3, every such word is in rounds.

For fixed $h≥3$, $a≥1$ and $n$, there exist ordinary requirements, a budget $1≤m≤n-2$ satisfying (1) with $g_m>0$, and a feasible word with $L≤m$ outside rounds if and only if

#eq(num:"(R)")[$ max(h+2,h a+1) ≤ n ≤ (2h-1)a-1. $]

Throughout this range we can take $m=h$ and every ordinary requirement below $n$. The same instance admits a word outside rounds with $L=m<E$, a round word with $E=L=m$ and a round word with $L>m$.

]

#block(above:14pt)[
#minor[Which task counts allow a repeated task in a row?]
#text(size:10.5pt)[Let $a$ vary under the hypotheses of (R). Each column gives the task count $n$. The two exclusions move two places to the right for each extra visit. The corollary on page 10 proves the pattern.]
#v(6pt)
#set text(font:sans,size:9.6pt,weight:600)
#table(columns:(55pt,) + (1fr,) * 12, inset:(x:0pt,y:2.8pt),align:center+horizon,stroke:1pt+white,

table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[Visits]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[5]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[6]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[7]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[8]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[9]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[10]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[11]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[12]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[13]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[14]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[15]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[16]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[4]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[5]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[6]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[7]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("EBF1F4"))[#text(fill:rgb("344E60"))[8]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("F5F7F8"))[#text(fill:rgb("637786"))[–]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("FBE5DB"))[#text(fill:rgb("A0310C"))[×]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
table.cell(fill:rgb("D7EEE8"))[#text(fill:rgb("005B4F"))[＋]],
)
#v(3pt)
#grid(columns:(1fr,1fr,1fr),align:center,[#text(fill:teal)[＋  Possible for some data]],[#text(fill:rgb("A0310C"))[×  Excluded by (S)]],[#text(fill:mid)[–  Below the lower bound]])
]
#pagebreak()

#lead[Proof. Equality in extraction.] Let $I$ be the affected tasks. Theorem 1 extracts $h$ disjoint groups from $I$. Thus their combined slack is at least $h a$, whereas the slack of $I$ is at most $h a$ by (1). Since $g_m>0$, we have $abs(I)=m$ and sum over $I$ of $g_i$ equal to $h a$.

In each space between consecutive visits of $X$ choose any contiguous block of $n+a-1$ slots. The proof of Theorem 1 uses only the length, disjointness and absence of $X$, so it works for every such choice. For each represented task mark one of its shortest nonempty intervals over all blocks. Discard classes and select $h$ survivors as before. Together they cover at least $h a$ starts counted across classes. Their total interval length is at most the total slack of their distinct tasks, which is at most $h a$. Equality uses all of $I$, since each task in $I$ has positive slack. Each selected interval has length $g_i$.

Only marked intervals survive. The shortest choice therefore implies that every nonempty interval of each represented task has length $g_i$. For any pair $u<v$ giving such an interval, in local coordinates,

#eq[$ v-u=n-g_i, quad u ≤ a, quad v ≥ n. $]

Indeed, neither the bound $n-(v-u) ≤ g_i$ nor the intersection with $[1,a]$ can have lost any length. At least $1+M_r$ pairs cover start 1 of block $r$. Each must end at local slot $n$. At most one consecutive pair can end there, so $M_r=0$. Every ordinary task occurs in each block. Each affected task supplies a pair. It therefore uses all $h+1$ visits in the blocks, twice in one block and once in every other block.

#lead[The $X$ gaps are exact.] Suppose an intervening space contains an extra slot. Take the first possible block there and then shift only that block one slot to the right. In the original block the pair covering start 1 has positions $(u,n)$. If $u=1$ the shift leaves an affected visit outside the blocks. If $u>1$ the pair $(u-1,n-1)$ still covers start 1 but ends too early. Both conclusions contradict the preceding argument applied to the shifted selection.

#lead[The end rows.] $X$ and every unaffected task occur exactly once per row by separation and multiplicity. Only the first block can meet the first row. A repeated affected task in that row would have both visits there in this block. They belong to its first window, so the later visit has local position at least $n$, beyond the first row since the block begins after $X$. This proves the first row is a permutation. Reverse time for the last. For $k=3$ the remaining visit counts also fix the middle row.

#pagebreak()

#lead[Why a failure needs two displaced visits.] Now take $h≥3$, $a≥1$ and $m≤n-2$. The span of $X$ gives $n≥h a+1$. Theorem 1 extracts $h$ disjoint nonempty groups from $I$ and $abs(I)=m$, so $h≤m≤n-2$.

Write $x$ for the first column of $X$. Its column in row $r$ is $x+(r-1) a$. Block $r$ now comprises all $n+a-1$ slots strictly between visits $r$ and $r+1$ of $X$. Its first $d_r=n-x-(r-1) a$ slots lie in row $r$, the rest in row $r+1$. Since $x≥1$ and $x+h a≤n$, we have $a≤d_r≤n-1$.

For each $i$ in $I$ let $j(i)$ denote the unique block containing two of its visits. Their local positions $u_i$ and $v_i$ satisfy $u_i≤a$, $v_i≥n$ and $v_i-u_i=n-g_i$. Thus $g_i≤a$. The two visits lie on opposite sides of the row boundary. $X$ and every unaffected task occur once per row, leaving exactly $m$ slots in each row for affected tasks.

For comparison, assign the visits of $i$ to rows as follows. Before block $j(i)$ assign its single visit in block $r$ to row $r$. In block $j(i)$ keep both visits in their actual rows. After that block assign its single visit in block $r$ to row $r+1$. This assigns one visit to every row for each affected task. No positions are prescribed.

Consider the cut just after row $r$. The actual and assigned counts of affected visits to its left both equal $r m$. Only block $r$ straddles this cut. Its doubled visits agree with their assignments. Thus the following two kinds of single visits in block $r$ have equal counts.

#rowtable((1fr,1fr,1fr,1fr,),
[#tag(sz:8pt)[DOUBLED IN]], [#tag(sz:8pt)[POSITION]], [#tag(sz:8pt)[ASSIGNED ROW]], [#tag(sz:8pt)[ACTUAL ROW]],
[Block $j<r$], [$w$], [$r+1$], [$r$],
[Block $t>r$], [$y$], [$r$], [$r+1$]
)

These assignments give the visits of each affected task in their original order. In rounds its visits lie in rows 1 through $k$ in order, so every assignment agrees with the word. Conversely, agreement puts each task in every row. Hence a failure gives a block $r$ with both kinds of displacement.

Choose one of each, with local positions $w$ and $y$ and doubled blocks $j$ and $t$ respectively. Then

#eq[$ j < r < t, quad w ≤ d_r < y. $]

Successive block starts are $n+a$ apart. From the last visit of $i$ in one block to its first in the next, the local position can decrease by at most $a+g_i≤2a$, since the distance is at least $n-g_i$. Start at the second visit in $j$ and go forward to $r$. Start at the first visit in $t$ and go backward to $r$. The two bounds give

#eq[$ n-2a(r-j) ≤ w < y ≤ a+2a(t-r). $]

It follows that $n < a+2 a(t-j) ≤ (2 h-1) a$. Integrality gives the upper bound in ($R$).

#pagebreak()

#lead[Construction.] Assume ($R$). Set $m=h$ and choose $h$ ordinary tasks A, $B_2$,...,$B_(h-1)$, $Z$ with requirement $n-a$. Give the other $n-h-1$ ordinary tasks requirement $n-1$ and call them fillers. They too have distinct labels. The top $h$ slacks sum to $h a$, even if $a=1$. Put

#eq[$ x=min(a,n-h a), quad c_j=x+j a quad (0≤j≤h), quad q=c_h, quad z=max(q,n-a+1). $]

Then $1≤x≤a$, $q≤z≤n$ and $0≤z-q≤(h-3) a$. To see the last bound, if $x=n-h a$ then $q=n$. Otherwise $x=a$ and $q=(h+1) a$, so

#eq[$ z-q=max(0,n+1-(h+2)a)≤(h-3)a. $]

In particular $z=q$ when $h=3$. The columns $c_0,⋯,c_h$ are marked.

In row $r$ put $X$ at $c_(r-1)$. Put $B_j$ at $c_j$ through row $j$ and at $c_(j-1)$ thereafter. The rest of the construction is as follows.

#block(above:7pt,below:8pt)[#set text(size:10.7pt)
#set par(justify:false)
#table(columns:(83pt,1fr),stroke:(x:none,y:0.4pt+sep),fill:(x,y)=>if y==0 {pale},inset:(y:5.5pt,x:6pt),[#tag[ROW]],[#tag[PLACEMENT OF A, Z AND THE FILLERS]],
[1],[Put A at $c_1$, $Z$ at $n$ and fill all remaining columns with the fillers in any fixed order.],
[2],[Put A at $x$ and $n$, omit $Z$ and leave the fillers in place.],
[3],[Put $Z$ at 1 and $z$ and omit A. If $x>1$ move the filler at 1 to $x$. If $z<n$ move the filler at $z$ to $n$. All other fillers stay put.],
[$4,⋯,h$],[Put A at 1. Place $Z$ at $b_r=max(q,z-(r-3) a)$, with $b_3=z$. Whenever $Z$ moves, exchange it with the filler at its new column. All other fillers stay put.],
[$h+1$],[Put A at 1 and $Z$ at $c_(h-1)$. Keep all fillers in place.],
)]

#lead[Checking the slots.] Empty row ranges contribute nothing. Rows 1 and 2 use $c_0,⋯,c_(h-1)$ and column $n$ for the non-fillers. In rows 3 through $h$, $X$ and the $B_j$ fill $c_1,⋯,c_(h-1)$. Thus $x$ is available and all columns at least $q$ lie to their right. If $x>1$ and $z<n$, the two fillers in row 3 start on opposite sides of $c_1,⋯,c_(h-1)$, so their moves are disjoint. The same reasoning applies if just one or neither moves. From row 3 through $h$, aside from the single right-hand $Z$, the entire interval $[q,n]$ contains fillers. Each leftward move of $Z$ therefore has a filler to exchange with. At row $h$ it has reached $q$. In the final row $X$ and $Z$ exchange $c_(h-1)$ and $q$, while A occupies 1, including when row $h$ was row 3. This proves disjointness and all row lengths.

Each named task has $h+1$ visits. $X$ has every gap $n+a$, each $B_j$ drops by $a$ once, and fillers never move left. A has successive gaps $n-a$, $n-x$, $n+1$ and then $h-3$ copies of $n$. For $Z$ the first gap is $n+1$, the within-row distance is $z-1≥n-a$, the next $h-3$ drops are between 0 and $a$, and the final drop is $a$. All requirements hold. The only failed rows are 2 and 3. In particular $L=h=m$ and

#eq[$ E=h+2+ceil((z-q)/a). $]

#pagebreak()

#lead[Two round words.] To obtain $E=L=h$, place $Z$ at $q$ in row 1, exchanging it with the filler there if $q<n$. Then exchange $X$ with the next marked task at every transition.

For a round word with $L>m$, start with the original first row. Move $X$ along $c_0,⋯,c_h$, keeping the ordinary order. For $a=1$ only, increase the last $X$ column by one. This fits since $x=1$ in that case and $n≥h+2$. Each ordinary task passed by $X$ moves left once by one. Thus $E=L=h a$ for $a≥2$ and $E=L=h+1$ for $a=1$. This proves both directions of ($R$). #h(1fr)#endmark

#theorem[

#lead[Corollary.] For $k≥4$ allow $a≥1$ to vary. With the same existential choice of ordinary requirements, budget $m≤n-2$ and feasible word as in ($R$), failure of rounds is possible exactly for

#eq(num:"(S)")[$ n≥k+1, quad n ∉ {2k-3,2k-2}. $]

For $k=2$ or 3 no such failure is possible. For $k=4$ the minimum is seven tasks. For every $k≥5$ the minimum is $k$+1.

]

#lead[Proof.] At $a=1$, ($R$) gives $[h+2,2 h-2]$, empty when $h=3$. For $a≥2$ the intervals start at $h a+1$. Consecutive intervals meet or are adjacent because $(2 h-1) a≥h(a+1)+1$ for $h≥3$ and $a≥2$. They cover all integers from $2 h+1$ onward. The only missing integers among $n≥h+2$ are $2 h-1$ and $2 h$. Substituting $h=k-1$ proves ($S$). #h(1fr)#endmark

#rowtable((1fr,3fr),
[#tag(sz:8pt)[VISITS]], [#tag(sz:8pt)[TASK COUNTS ADMITTING SOME FAILURE]],
[4], [7 onward],
[5], [6, then 9 onward],
[6], [7 and 8, then 11 onward],
[7], [8 through 10, then 13 onward]
)

#lead[Example.] For $h=3$, $a=2$ and $n=7$, write B for $B_2$ and C for $Z$. In the order $X$,A,...,F the requirements are (9,5,5,5,6,6,6). Here $m=3$. The construction and the two round words give

#rowtable((1fr,38pt,38pt),
[#tag(sz:8pt)[SCHEDULE IN ROW ORDER]], [#tag(sz:8pt)[E]], [#tag(sz:8pt)[L]],
[#text(font:mono,size:10.2pt)[XDAEBFC ADXEBFA CDBEXFC ADBECFX]], [5], [3],
[#text(font:mono,size:10.2pt)[XDAEBFC ADXEBFC ADBEXFC ADBECFX]], [3], [3],
[#text(font:mono,size:10.2pt)[XDAEBFC DAXEBFC DAEBXFC DAEBFCX]], [6], [6]
)

In the first word, row 2 repeats A and row 3 repeats C. All three words start with the same permutation. The last exceeds the limit on affected tasks. Conditions ($R$) and ($S$) classify when some choice of data permits failure. They do not say that every slack list or every budget at those sizes permits it.

Theorem 2B asks whether a given word must already be in rounds. Theorem 1 always provides a round alternative in this one-strict setting. The unrestricted question with three visits and several strict tasks is outside these results.

#pagebreak()

#major[4   A valid starting schedule does not remove the hardness]

#theorem[

#lead[Theorem 3.] With variable $k$, deciding whether $E≤m$ is possible is strongly NP-complete even when all the following restrictions hold.

- Exactly one requirement exceeds $n$, and it meets the span bound with equality. 
- Every other requirement is below $n$. All requirements are distinct except for repeated copies of $n-1$. 
- A valid round schedule is supplied with the input. 
- $m = 3(k-1)$.

The decision result also holds for $L≤m$ and for a restriction to round words. Counting the labeled words with $E≤m$ is \#P-complete under polynomial-time metric reductions, both with and without rounds.

]

#lead[Proof.] We use the strong, solution-preserving reduction from 3SAT to numerical three-dimensional matching with distinct integers in [4, Problem 2 and the proof of Theorem 3, steps 1-3]. Its solutions are unordered partitions into triples with one element of each type. A matching is identified by its set of triples. The cited chain preserves the number of assignments and has polynomially bounded integers. We give the translation to bounded sizes explicitly.

Write $h$ for the size of each type and $t$ for the target. We can use positive integral $t$, as in the reduction. Following [4, step 4 of the proof of Theorem 3], encode the three types by $8 u+1$, $8 v+2$ and $8 w-3$ respectively. Put $T=8 t$ and call the resulting $3 h$ distinct positive sizes $x_i$. Their sum is $h T$. Of the triples of residues from $1,2,-3$ with repetitions allowed, only one of each has sum zero modulo 8. Consequently a triple sums to $T$ exactly when the corresponding three elements form a source triple. The partition count is unchanged.

The congruences alone do not impose the strict size bounds of [4, Definition 1]. For example, in the construction with $t=19 q^6$ the first type has sizes $8(2 q^6+i q-ℓ)+1 < T/4$ for $q≥2$ and $1≤i,ℓ≤q/2$, writing $ℓ$ for the cited local index. We enforce both strict bounds by a uniform shift. Define

#eq[$ C=1+T+2 max_i x_i, quad b_i=x_i+C, quad B=T+3C. $]

Then $4 b_i-B=4 x_i+C-T>0$ and $B-2 b_i=T+C-2 x_i>0$. All $b_i$ are distinct, at least two, and sum to $h B$. Each triple gains exactly $3 C$, so this transformation preserves precisely the valid triples. Conversely the bounds $B/4 < b_i < B/2$ force every group of sum B to have exactly three members. The shift preserves polynomial size on unary inputs. Write $Z$ for the number of unordered partitions of these distinct sizes into unordered triples of sum B.

#pagebreak()

#minor[From integer sizes to tasks]

Choose the parameters

#eq[$k=h+1, quad a=B, quad n=h B+1, quad m=3h, quad f_X=n+B.$]

Give the $3h$ item tasks requirements $n-b_i$. Give the remaining $h B-3h$ tasks requirement $n-1$.

All $h B$ ordinary tasks can supply one unit. A valid starting schedule is obtained by taking $h$ successive groups of B ordinary labels in input order, each contribution one. Theorem 1 constructs it directly. The largest $3 h$ slacks are precisely the items and total $h B$, so (1) holds. A word with $E≤3 h$ therefore divides exactly those items into $h$ groups of sum B. The strict size bounds force three items per group. Conversely any such partition produces a word within budget. Theorem 1 equates both decision objectives and permits rounds.

Formula (2) gives exactly

#eq(num:"(3)")[$ Z dot h! dot 6^h dot (h B-3h)! $]

affordable words. The factor $h!$ orders the triples, $6^h$ orders their members, and the final factorial orders the stationary tasks. All affordable words are rounds. The supplied schedule is fixed and contributes no multiplicity. One call for the number of words followed by exact division recovers $Z$. The factor has polynomial bit length. The division gives a polynomial-time metric reduction.

The construction, including the supplied word, is polynomial on unary inputs. For membership, feasibility forces $k≤n$ by the span bound. A labeled word has a polynomial-length fixed-width encoding and can be checked in polynomial time. Reject invalid encodings. This gives the NP and \#P upper bounds with one encoding per counted word. #h(1fr)#endmark

#lead[Unbudgeted feasibility.] Replace the filler requirements $n-1$ by $n$ and omit the supplied word. Only the item tasks can contribute. The same reduction and Theorem 1 give strong NP-completeness for plain feasibility with one strict task. Here the ordinary tasks with requirements below $n$ have pairwise distinct requirements. Formula (3) concerns the event budget. We make no claim that it counts all feasible words without that budget.

General two-visit hardness is [1, Theorem 10]. Our reduction uses variable $k$ and allows repeated filler requirements. It leaves the two-visit simple-set question [1, Conjecture 24] open. When $k$ is fixed in the one-strict family, reject a failed span bound first. Then $a≤n-1$ and loads capped at $a$ in $h$ bins give at most $(a+1)^h$ states. For a budget $m$, take up to the $m$ largest capped slacks. Replacing an item by a larger one preserves a cover. Assign each chosen item to a bin in turn, considering all possible bins and capping each load at $a$. Unused items can be assigned arbitrarily. Reaching $(a,⋯,a)$ decides both budgets in polynomial time for fixed $k$.

#pagebreak()

#major[5   When a single sum suffices]

Assume $h a ≤ n-1$. Put $c_i=min(g_i,a)$, $s=$ number of positive slacks and $D=max(0,h a-s)$. The following test concerns plain feasibility.

#theorem[

#lead[Theorem 4.] If $s ≥ h ceil(a \/ 2)$, feasibility is equivalent to

#eq(num:"(4)")[$ sum_i c_i ≥ h a. $]

For every odd $a≥3$ and $h≥2$ the threshold on $s$ is sharp.

]

#lead[Proof.] Necessity follows from Theorem 1. When $s≥h a$ one can use $h a$ unit contributions. Otherwise $D>0$ and (4) allows a choice of integers $b_i$ between 0 and $c_i-1$ for positive-slack tasks, with sum $D$.

Pack the items of size $1+b_i$ with $b_i>0$ in decreasing order of size into bins of capacity $a$. Open a new bin only when the current item does not fit in the current bin. If this happens at size $1+b$ and the current bin has $r$ items with total increment $R$, then $R≥r b$. Consequently $r+b ≤ r b+1 ≤ R+1$ and

#eq[$ a<R+r+1+b≤2R+2. $]

Thus every bin closed by a failure has $R≥floor(a \/ 2)$. Since $D≤h floor(a \/ 2)$, there cannot be $h$ such closed bins and another positive increment left to pack. At most $h$ bins are used. Fill their holes, including any empty bins, with the remaining unit contributions. The total size is $s+D=h a$, giving the desired groups.

For sharpness take $a=2 b+1$ with $b≥1$, $n=h a+1$, and give $h b+1$ ordinary tasks slack 2 and $h-2$ tasks slack 1. Give all others slack zero. Then $s=h(b+1)-1$ and (4) is tight. Each group of odd sum $a$ needs a unit item, and there are only $h-2$. The total is exactly $h a$, so a cover cannot discard slack or overfill any group. Thus there is no cover. #h(1fr)#endmark

#major[6   An exact algorithm]

The optimization in Theorem 1 can be solved in time and space

#eq[$ exp(O(sqrt(h a))) times "poly"("input size"). $]

The dependence on $h a$ is at most $exp(O(sqrt(n)))$ after checking the span bound. For feasibility alone it can be reduced to $exp(O(sqrt(D)))$ times a polynomial. The elementary arguments follow.

#pagebreak()

#minor[Finding a minimum cover]

Sort the positive $c_i$ decreasingly. A minimum cover can be sought in prefixes by exchanging selected tasks for larger ones. Stop adding items when their total reaches $(h-1)(2 a-1)+a$ or the list ends. At that threshold, accumulating items until each group reaches $a$ must produce $h$ groups, since a completed group uses at most $2 a-1$. In either case the retained sum $S$ is at most $(h-1)(2 a-1)+2 a-1=h(2 a-1)$, strictly less than $2 h a$. The last item can overshoot the threshold by at most $a-1$.

For each submultiset keep the lexicographically largest attainable pair (number of completed groups, current unfinished load). Append one item, closing a group and resetting the load to zero if the new load reaches $a$. This update preserves lexicographic order weakly. Even a state one group behind can only catch up by resetting to zero. Thus it suffices to try each possible last item after the best state of the smaller multiset. Initialize the empty state at $(0,0)$. Any cover can be ordered group by group. Each group yields at least one completion regardless of the incoming load. Conversely, each completion is a disjoint group. The first prefix reaching $h$ gives the minimum $M$. Parent pointers give a schedule.

If weight $j$ has multiplicity $m_j$ the number of states is $product_j (m_j+1)$. For $λ>0$, bounding each corresponding geometric sum gives

#eq[$ product_j (m_j+1) ≤ exp(λ S) product_(j≥1) (1-exp(-λ j))^(-1). $]

The logarithm of the infinite product is $sum_(r≥1) 1 \/ [r(exp(λ r)-1)] ≤ 2 \/ λ$, using $exp(x)-1≥x$ and $sum_(r≥1) 1 \/ r^2 ≤ 2$. Choosing $λ=1 \/ sqrt(S)$ proves the claim when $S>0$. For $S=0$ feasibility fails.

For plain feasibility, Theorem 4 deals with $s ≥ h ceil(a \/ 2)$. In the remaining cases $D>h floor(a \/ 2)$, giving $h a<3 D$ when $a≥2$. If $a=1$, (4) decides feasibility directly. This proves the second time bound. The improved dependence on $D$ is not asserted for minimum cost.

#major[7   Reproduction and scope]

Run with standard Python 3.10 or newer, assertions enabled.

#example[python3 -I pinwheel.py]

For each $n$ from 2 to 7, every $h,a≥1$ with $h a≤n-1$ and every sorted list of $n-1$ ordinary requirements from 1 through $n$ was included. The multiset algorithm and a separate bin-load algorithm agreed on all 16,136 cases. The program constructed and checked schedules in the 14,847 feasible cases. This comparison alone tests two group algorithms.

#pagebreak()

#minor[Counting feasible words]

A separate recursive search counts labeled words without imposing rounds or using the extraction theorem. Identical residual task states are merged with multiplicity retained. For $n=2$ through 5 it checked every one of 680 profiles. Of these, 573 were feasible and 107 were infeasible. Both minima agreed with the group algorithm throughout. Among 277 profiles satisfying (1) with $g_m>0$, the count was positive in 139 and zero in 138. All 2,191 affordable words were rounds, and the counts agreed with (2) case by case.

The separate seven-task controls in Section 1 have 96 and 864 event-minimizing words, respectively. The three-task control after (2) has ten event-minimizing words, eight in rounds. This three-task case is included in the 680 profiles. The seven-task examples are extra.

One larger control uses $n=13$, $h=2$, $a=6$, six labeled tasks of slack 2 and six of slack 1. Give the schedule a budget of six events. The endpoint sum bound alone forces each event to save two units, with all other ordinary gaps equal to 13. The checker enumerates exact covers of the remaining slots by labeled visit triples under that restriction. It allows a label to incur two events and imposes no rounds. The result is 518,400 words, agreeing with ten unordered splits of six labeled tasks into triples times $2! dot 6^2 dot 6!$. This tests the counting factor with repeated task sizes. It uses the endpoint bound and is separate from the unrestricted census.

A direct check of the stronger assertion in Theorem 1 enumerates all labeled words with $k$ copies per task satisfying the $X$ separation for $2≤n≤4$, $2≤k≤n$, together with $n=5$, $k=2$. It uses every $a≥1$ meeting the span bound. For each word, interval extraction constructs a round word. Each ordinary task has at most one early return and its amount is bounded by that task’s original largest early amount (zero if none). The output preserves every ordinary requirement that the input word could have met. This covers 92,715 word and parameter combinations across 13 triples ($n$,$k$,a). The repeated-label example in Section 2 is a separate test at $n=5$, $k=3$. The checker also verifies both examples following (2).

For ($R$) the checker tests $h=3$ through 20, $a=1$ through 12 and every integer $n$ in the indicated range. For 14,508 instances it builds the three words and checks multiplicities, gaps, both costs and the exact failed rows. These 43,524 words include 303 with $n≤18$, also checked by counting visits in every requirement-length window. The three printed words match the construction. For $h=3$ through 50 and $h+2≤n≤10 h$ the union over $a$ in ($R$) agrees with ($S$).

#minor[Checking the limit on affected tasks]

An additional search sets the slack of each unaffected task to zero. This preserves any particular word with $L≤m$, since those tasks already have gaps at least $n$. The remaining slacks then sum to $h a$ by Section 3B. Conversely a profile of total slack $h a$ satisfies (1) with $m$ equal to its number of positive entries, and necessarily $L≤m$. For $n=2$ through 6 we enumerate all such sorted profiles satisfying the span bound. We search by multiplicities and requirements alone, identifying words up to relabeling tasks with equal requirements by their order of first appearance. The structural assertions are tested only on completed words.

#pagebreak()

#minor[Results of the additional search]

Across 83 parameter profiles there are 16,669 representative words, of which 11,732 fail rounds. The only profile with a zero slack and a failure has $n=6$, $h=4$, $a=1$ and slacks $(0,1,1,1,1)$, with 128 failures among 640 words. At $n=7$, $h=3$, $a=2$ the separate profile $(0,0,0,2,2,2)$ has 16 failures among 32 words. These counts use the modified requirements and symmetry convention just described. They are separate from the labeled counts in (2). Thus among $n≤6$ the only triple admitting a failure with $m≤n-2$ is $(n,h,a)=(6,4,1)$.

#lead[Testing the full range.] We now require at least one zero slack, equivalently $m≤n-2$ in the normalized profiles. A direct search places tasks in slot order, retaining waiting times, visits left, row membership and whether a row has already failed. It does not assume the block structure or use ($R$) to prune the search.

The search covers $n=3$ through 8, $1≤h≤n-2$, $h a≤n-1$, plus four triples ($n$,$h$,a) given by $(9,3,2)$, $(10,3,2)$, $(9,4,2)$ and $(9,4,1)$. Among 276 profiles at 54 triples, 16 profiles at eight triples admit a failure. Existence agrees with ($R$) for $h≥3$. No failures occur for $h=1$ or 2.

#lead[Optional larger checks.] With #text(font:mono,size:9pt)[python-sat] installed, the checker also accepts the argument #text(font:mono,size:9pt)[sat]. This test uses the structural facts proved in Section 3B before the upper bound, including the exact gaps of $X$ and the two positions of a repeated label in a block. It never assumes ($R$). The full intervals cover every start in each block and their total length is $h a$, so each start is covered exactly once. Equal-slack affected tasks can be named by the order of their pairs. Unchanged or right-moving columns of unaffected tasks remain so when sorted by rank in each row.

The resulting Boolean formula asks for a feasible word with some visit on the wrong side of its assigned row boundary. The checker reconstructs each witness and checks it against the original slot rules for that normalized profile. This conditional test agrees with the direct search on each of the 276 profiles. Four additional cases with $a=3$ illustrate the boundary.

The table counts profiles. Each positive answer is checked directly from its schedule. The exact totals also depend on the solver's negative answers, which have no independently checked certificates. For the two zero counts, ($R$) alone proves that every feasible schedule within the limit is in rounds.

#rowtable((0.6fr,0.6fr,0.6fr,1fr,2.2fr),
[#tag(sz:8pt)[n]], [#tag(sz:8pt)[h]], [#tag(sz:8pt)[a]], [#tag(sz:8pt)[TESTED]], [#tag(sz:8pt)[ADMITTING A FAILURE]],
[14], [3], [3], [30], [3],
[15], [3], [3], [30], [0],
[15], [4], [3], [77], [14],
[21], [4], [3], [77], [0]
)

#pagebreak()

#minor[Numerical encoding and scope]

For $q=2,4,6,8$ the checker tests the complete index ranges in the numerical encoding. Across 20,442 triples, the same 100 match the target before and after the shift. This finite check illustrates the algebraic equivalence and makes no complexity claim by itself.

This preprint presents mathematical proofs with finite checks. No result in this paper has been formally verified in Lean. No claim of publication priority is made.

#minor[Contributions and review status]

Michael S. Moniz directed the research. Astra (ChatGPT) developed the proofs, manuscript and checker. Claude (Opus 5.5) posed the question about a limit on affected tasks, identified the pattern for $a=1$ by finite search and wrote separate verification programs. Claude checked the structural argument, the range proof and the construction, then examined the merged text and the optional Boolean checker. These were AI-assisted reviews. The preprint has not undergone external peer review.

#minor[References]

#grid(columns:(22pt,1fr), [#lead[[1]]], [Sotiris Kanellopoulos. Finite Pinwheel Covering. ISAAC 2026. LIPIcs 399, 45:1-45:16. \ #link("https://doi.org/10.4230/LIPIcs.ISAAC.2026.45")[#text(font:sans,fill:teal,size:9.25pt)[https://doi.org/10.4230/LIPIcs.ISAAC.2026.45]]])

#grid(columns:(22pt,1fr), [#lead[[2]]], [S. F. Assmann, D. S. Johnson, D. J. Kleitman and J. Y. T. Leung. On a dual version of the one-dimensional bin packing problem. Journal of Algorithms 5(4), 502-525, 1984. \ #link("https://doi.org/10.1016/0196-6774(84)90004-X")[#text(font:sans,fill:teal,size:9.25pt)[https://doi.org/10.1016/0196-6774(84)90004-X]]])

#grid(columns:(22pt,1fr), [#lead[[3]]], [B. L. Deuermeyer, D. K. Friesen and M. A. Langston. Scheduling to Maximize the Minimum Processor Finish Time in a Multiprocessor System. SIAM J. Algebraic Discrete Methods 3(2), 190-196, 1982. \ #link("https://doi.org/10.1137/0603019")[#text(font:sans,fill:teal,size:9.25pt)[https://doi.org/10.1137/0603019]]])

#grid(columns:(22pt,1fr), [#lead[[4]]], [MIT Hardness Group, E. D. Demaine, H. Hall and J. Li. Tetris with Few Piece Types. FUN 2024. LIPIcs 291, 24:1-24:18. \ #link("https://doi.org/10.4230/LIPIcs.FUN.2024.24")[#text(font:sans,fill:teal,size:9.25pt)[https://doi.org/10.4230/LIPIcs.FUN.2024.24]]])

#grid(columns:(22pt,1fr), [#lead[[5]]], [Michael S. Moniz. When finite pinwheel schedules cannot be split into rounds. Version 1.0, Zenodo, 2026. \ #link("https://doi.org/10.5281/zenodo.25315527")[#text(font:sans,fill:teal,size:9.25pt)[https://doi.org/10.5281/zenodo.25315527]]])
#v(10pt)
#block(width:100%,inset:(x:12pt,y:10pt),fill:pale,stroke:(left:1.7pt+teal))[
#set text(font:sans, size:10pt)
#set par(leading:.62em,spacing:6pt,justify:false)
#tag[REUSE AND REPRODUCTION] #h(1fr) #text(fill:mid,size:9.6pt)[© 2026 Michael S. Moniz]
#v(5pt)
#grid(columns:(1fr,auto),row-gutter:4pt,
[Paper, figures, manuscript source and documentation], [#link("https://creativecommons.org/licenses/by-nc-sa/4.0/")[#text(fill:teal,weight:600)[CC BY-NC-SA 4.0]]],
[Python code], [#link("https://www.apache.org/licenses/LICENSE-2.0")[#text(fill:teal,weight:600)[Apache 2.0]]])
#v(5pt)
The companion archive includes the checker, the optional solver test and reference outputs. The visual guide on page 18 compares three schedules under the same requirements.
]
#pagebreak()
#let ink = rgb("132E42")
#let teal = rgb("00695F")
#let soft = rgb("E2F1EB")
#let pale = rgb("F1F5F7")
#let linecolor = rgb("C6D3D7")
#let rust = rgb("9F341D")
#let sans = "IBM Plex Sans"
#let sub = rgb("44606D")
#let key(body, size: 9pt, color: teal) = text(font:sans, weight:650, size:size, fill:color, tracking:0.55pt,body)
#let h2(body) = block(above:15pt,below:6pt)[#text(font:sans,weight:650,fill:ink,size:14pt,body)]
#set page(paper:"us-letter", margin:(x:43pt,top:48pt,bottom:48pt),header: [
#key[S.A.I.L.   /   MATHEMATICS] #h(1fr) #key(color:sub)[FINITE PINWHEEL COVERING    /    PAPER II]
#v(5pt)
#line(length:100%,stroke:0.7pt+linecolor)
],footer:[
#line(length:100%,stroke:0.7pt+linecolor)
#v(3pt)
#key(size:8.5pt,color:sub)[MICHAEL S. MONIZ    /    PREPRINT v1.0] #h(1fr) #key(size:8.5pt)[VISUAL GUIDE    /    §3B    /    18 OF 18]
])
#set text(font:"Libertinus Serif",size:12.2pt,fill:ink)
#set par(leading:0.56em,spacing:8pt,justify:false)
#text(size:26pt,weight:"bold",fill:ink)[When three tasks return early]
#v(7pt)
Seven tasks each need four visits. A round contains each task once. If only three tasks may return early, must every row of seven visits be a round?

#v(2pt)
#block(fill:pale,width:100%,inset:(x:12pt,y:9pt))[
#text(font:sans,size:10.2pt)[*Rules for all three schedules* #h(1fr) Minimum distance between visits to the same task]
#v(5pt)
#grid(columns: (1fr,1fr,1fr), [#key(size:10pt)[X]  #h(4pt) 9 slots], [#key(size:10pt)[A, B, C] #h(4pt) 5 slots], [#key(size:10pt)[D, E, F] #h(4pt) 6 slots])
]
#v(2pt)
A return is early if its distance is less than seven. $L$ counts the tasks with an early return. $E$ counts every early return, including repeats by the same task.

#let schedule(title,rows,cost,caption,c:teal) = [
#align(center)[#key(size:9pt,color:c,title)]
#v(2pt)
#table(columns:(1fr,)*7,stroke:white+1.2pt,inset:(y:7pt,x:0pt),align:center,
..rows.map(row=>row.clusters().map(ch=>{
let dupe=row.matches(ch).len()>1
let bg=if dupe {rgb("FBE5D9")} else if ch=="X" {soft} else {pale}
let fg=if dupe {rust} else if ch=="X" {teal} else {ink}
table.cell(fill:bg)[#text(font:sans,size:10.5pt,weight:if dupe or ch=="X"{750}else{500},fill:fg,ch)]
})).flatten())
#v(1pt)
#align(center)[#text(size:12pt,weight:650,fill:c)[#cost] #linebreak() #text(size:9.5pt,font:sans,fill:sub)[#caption]]
]
#v(5pt)
#grid(columns:(1fr,1fr,1fr),column-gutter:15pt,
schedule("REPEATED TASKS",("XDAEBFC","ADXEBFA","CDBEXFC","ADBECFX"),[$L=3$   #h(6pt) $E=5$],[Meets the task limit],c:rust),
schedule("FOUR ROUNDS",("XDAEBFC","ADXEBFC","ADBEXFC","ADBECFX"),[$L=3$   #h(6pt) $E=3$],[Minimizes both counts]),
schedule("FOUR ROUNDS",("XDAEBFC","DAXEBFC","DAEBXFC","DAEBFCX"),[$L=6$   #h(6pt) $E=6$],[Exceeds the task limit],c:sub))
#v(5pt)
*The left schedule shows why the answer is no.* A occurs twice in row two and C twice in row three. Each returns early twice, and B does so once. The middle schedule attains the same minimum of three affected tasks with only three early returns. The right schedule shows that the limit actually excludes a feasible schedule.
#v(4pt)
#block(width:100%,inset:(x:11pt,y:9pt),stroke:(left:2pt+teal),fill:pale)[
#key(size:8.6pt)[CHECK THE LEFT SCHEDULE] #h(1fr) #text(font:sans,size:9.5pt,fill:sub)[Consecutive distances in slots]
#v(5pt)
#grid(columns:(1fr,1fr,1fr,1fr,1.32fr), [*X*  9, 9, 9], [*A*  #text(fill:rust)[5, 6], 8], [*B*  7, #text(fill:rust)[5], 7], [*C*  8, #text(fill:rust)[6, 5]], [*D, E, F*  7, 7, 7])
]
#h2[Where the answer changes]
Let $n$ be the number of tasks and $k$ the visits per task. Only X requires more than $n$ slots, with requirement $n+a$. Each ordinary task has slack $n$ minus its requirement. Suppose the largest $m$ slacks are positive and sum to $(k-1)a <= n-1$, with $m <= n-2$. In the example the three largest slacks are 2, 2 and 2, exactly enough for three advances of two slots by X.
#v(1pt)
#table(columns:(.84fr,1.78fr,1.78fr), align:(left,left,right), inset:(x:7pt,y:6pt),stroke:(x:none,y:0.45pt+linecolor),fill:(x,y)=>if y==0 {pale},
[#key(size:8.5pt)[VISITS]], [#key(size:8.5pt)[SCHEDULES WITH $L <= m$]], [#key(size:8.5pt)[TASK COUNTS WITH A REPEAT]],
[Two or three],[Every row is a permutation.],[None],
[Four],[A middle row can repeat a task.],[$n ≥ 7$],
[Five or more],[A middle row can repeat a task.],[$n≥k+1$ except $2k-3$, $2k-2$])
#v(3pt)
#text(font:sans,size:10.1pt,fill:sub)[*Theorem 2B.* Let the extra requirement $a$ vary for the table above. The first and last rows are permutations under the tight slack condition with $L≤m$. With three visits the remaining counts force the middle row to be a permutation too. Whenever a row can repeat a task, a schedule in rounds is also possible within the same limit. The unrestricted three-visit question remains open in this work.]
