# A sharp diagonal estimate and rigidity for three corners

Let the unit square have vertices $A=(0,0)$, $P=(d,d)$, $C=(d,-d)$ and $D=(2d,0)$ in orthonormal $(u,v)$ coordinates, where $d=1/\sqrt2$. Write $L=(2+\sqrt3)d$ and $[z]_+=\max(z,0)$. A continuum is a compact connected set. All lengths below are Hausdorff lengths. The estimates allow continua and barriers to extend outside the square.

## A sharp component inequality for any projection direction

Fix any orthonormal coordinates $(u,v)$ in the plane. Given two points in a continuum, set $a=|\Delta u|$, $b=|\Delta v|$, and define

$$F(a,b)=\begin{cases}\sqrt{a^2+b^2}-a,& b\le\sqrt3\,a,\\[2pt](\sqrt3\,b-a)/2,& b\ge\sqrt3\,a.\end{cases}$$

The two expressions agree at the boundary. Write $w_u(E)=\max_Eu-\min_Eu$ and $W_u(E)=\sup_{p,q\in E} F(|u(p)-u(q)|,|v(p)-v(q)|)$.

**Theorem.** Every finite-length continuum satisfies

$$\mathcal H^1(E)\ \ge\ w_u(E)+W_u(E).$$

The penalty $F(a,b)$ is the largest possible bound from the two coordinate differences alone. Fix any $p,q\in E$ and take a simple rectifiable arc $G\subset E$ joining them. Such an arc exists in a finite-length continuum. Projection is 1-Lipschitz and $u(E)$ is an interval, so $\mathcal H^1(E\setminus G)\ge w_u(E)-w_u(G)$. Put $w=w_u(G)\ge a$. The variation of $u$ along the arc is at least $2w-a$ because the arc visits both projection extrema, in one of their two possible orders. The variation of $v$ is at least $b$. The triangle inequality applied to $(|u'|,|v'|)$ in arclength parameters gives

$$\mathcal H^1(G)-w\ge\sqrt{(2w-a)^2+b^2}-w.$$

The right side has minimum over $w\ge a$ at $w=a$ if $b\le\sqrt3a$, and at $w=(a+b/\sqrt3)/2$ otherwise. The zero-displacement case is immediate. Adding the remainder estimate and taking the supremum proves the theorem. For sharpness at prescribed $(a,b)$ use the straight segment from $(0,0)$ to $(a,b)$ in the first range. In the second range start at $(0,0)$, go in direction $60^\circ$ to $(w,\sqrt3 w)$ and then in direction $120^\circ$ to $(a,b)$. Its width is $w$ and its coordinate variations realize equality. This sharpness statement concerns the two-point estimate for a continuum.

**Additivity for unrestricted barriers.** Let $B$ be any measurable finite-length opaque barrier of the square and $(E_j)$ any finite or countable collection of compact connected subsets of $B$ with pairwise length-null intersections. With $I_j=u(E_j)$ and $I_Q=u(Q)$,

$$\mathcal H^1(B)\ge |I_Q|+\sum_j W_u(E_j)+\left(\sum_j |I_j|-\left|I_Q\cap\bigcup_j I_j\right|\right).$$

Indeed the residual material must project onto $I_Q\setminus\bigcup_j I_j$. Its length is at least the Lebesgue measure of this set, and the component inequality applies to each $E_j$. The term in parentheses is nonnegative. The same argument applies to a barrier for one parallel family of lines. The argument uses neither location restrictions nor a prescribed number of components.

For a square diagonal projection $|I_Q|=2d$, any shorter-than-$L$ barrier must therefore have $\sum_j W_u(E_j)<\sqrt3d$ in each diagonal direction, with a further deduction for overlaps and exterior projections. For example, a single continuum containing the opposite corners $P,C$ has $F(0,2d)=\sqrt3d$ and already forces $L$. The same exclusion applies if several genuinely disjoint continua have combined penalties this large, even if each meets at most one square corner. These estimates do not force the threshold for all barriers.

## Diagonal reach

**Lemma.** Let a finite-length continuum $E$ contain $A,P,C$ and set $t=\max_E u$. Then

$$\mathcal H^1(E)\ \ge\ t+\sqrt3 d.$$

**Proof.** Choose $X\in E$ with $u(X)=t$. A rectifiable tree in $E$ joining four specified points has length at most $\mathcal H^1(E)$. Indeed a finite-length continuum is arcwise connected, and one constructs such a tree by adding one simple arc at a time, stopping at the first contact with the existing subtree. Prune nonterminal leaves. Treat an internal terminal as a leaf on an edge of length zero, resolve any vertex of degree four by an edge of length zero, and suppress unmarked vertices of degree two. Coincident terminals may be separate zero-length leaves. This gives a binary four-terminal topology with one of the three splits below.

Assign vectors $f_i$ to the four leaves whose sum is zero. Summing along oriented tree edges shows that $\sum_i f_i\cdot x_i$ is a sum of edge displacements dotted with the net force on the leaves beyond each edge. If every cut force has norm at most one, that sum is at most the tree length. For the split $PX\mid AC$ use

$$f_A=(-1,0),\quad f_P=(-1/2,\sqrt3/2),\quad f_C=(1/2,-\sqrt3/2),\quad f_X=(1,0).$$

The leaf forces and the internal cut force $f_P+f_X$ all have norm one. The resulting lower bound is $t+\sqrt3 d$. Reflecting in $v=0$ proves the same bound for $CX\mid AP$. For $AX\mid PC$, the two paths $AX$ and $PC$ have disjoint edges, so their lengths sum to at least $t+2d$. This proves the lemma. The estimate is sharp for each $t\ge d$: take the Steiner tripod of $A,P,C$ and adjoin a horizontal segment from $P$ to $(t,d)$. Its length is $(1+\sqrt3)d+(t-d)$.

**Barrier consequence.** Let a measurable barrier $B$ contain $E$. It suffices that $B$ meet every line $u=s$ for $s\in(t,2d)$, with no conditions on other directions. The projection of $B\setminus E$ then covers this interval, so

$$\mathcal H^1(B)\ \ge\ t+\sqrt3 d+[2d-t]_+\ \ge\ L.$$

More generally, if the projection misses a subset of length at most $m$ of that interval, the bound becomes $L-m$. The usual tripod and the separate half diagonal $[(d,0),D]$ attain $L$ and are a genuine barrier. The tripod projects to the same intervals as its triangular hull. The hull and the half diagonal meet at $(d,0)$, and together their convex hull is the square. Their projected intervals therefore cover the projection of the square in every direction.

**Exterior support version.** The same barrier bound holds when the continuum meets the following three sets, even if it contains none of the square's vertices:

$$u\le0,\qquad v\ge d+|u-d|/\sqrt3,\qquad v\le-d-|u-d|/\sqrt3.$$

Choose such contacts $a,p,c$. In both nontrivial splits, the $A$ force is $(-1,0)$, the $P$ force is one of $(\pm1/2,\sqrt3/2)$, and the $C$ force is one of $(\pm1/2,-\sqrt3/2)$. Each contact contributes at least the dot product at its corresponding vertex. In the last split the $AX$ path costs at least $t-u(a)\ge t$, and the $PC$ path costs at least $v(p)-v(c)\ge2d$.

## Rigidity at equality

**Theorem.** Let $B$ be a bounded, measurable, countably $1$-rectifiable opaque barrier of length $L$. If $B$ contains a continuum $E$ through $A,P,C$, then $B$ agrees up to a set of $\mathcal H^1$ measure zero with the Steiner tripod joining these three vertices and the separate segment $[(d,0),D]$. There is no restriction on the number of components. The boundedness assumption here permits differentiation under the integral below.

**The continuum.** Equality forces $d\le t\le 2d$, equality in the diagonal reach lemma, and $\mathcal H^1(B\setminus E)=2d-t$. The split $AX\mid PC$ has strict slack. In the $PX\mid AC$ split, equality requires every nonzero edge displacement to point precisely along its unit force and to have arc length equal to its displacement length. Write $J$ for the $AC$ junction and $K$ for the $PX$ junction. The leaf $A$ gives $v(J)=0$, and the direction $(1/2,-\sqrt3/2)$ toward $C$ gives $J=(d-d/\sqrt3,0)$. Next $K-J$ points along $(1/2,\sqrt3/2)$ and $P-K$ along $(-1/2,\sqrt3/2)$, allowing length zero. As $P-J$ already points along $(1/2,\sqrt3/2)$, this forces $K=P$. Finally $X-K$ is horizontal to the right. The tree is the tripod and a horizontal segment from $P$ to $(t,d)$. The reflected split gives the segment from $C$ to $(t,-d)$. The continuum equals this tree: any additional point at positive distance $r$ from the compact tree would give, by connectedness and the distance function, at least $r$ extra length.

**The remaining horizontal material.** Write $R=B\setminus E$. First suppose $t<2d$. Projection covers $I=(t,2d)$ and $\mathcal H^1(R)=|I|$. The area formula for $u$ on $R$ now gives all three equality conditions: the approximate tangent is horizontal at almost every point of $R$, the $u$-fiber over almost every $s\in I$ consists of one point, and almost every point of $R$ lies over $I$. Denote the height of this unique point by $g(s)$. The area formula identifies integration against length on $R$ with integration in $s$ over $I$ via $(s,g(s))$.

Take any smooth nonnegative test function $\phi$ with compact support in $I$ and put $p_h=u+hv$. The support lies in $p_h(Q)$ since $AD\subset Q$, and is disjoint from $p_h(E)$ whenever $|h|$ is small, by compactness of $E$ and $\max_E u=t$. Opacity forces $p_h(R)$ to contain that support. Since the tangents on $R$ are horizontal, the tangential Jacobian of $p_h$ equals one. Thus for both signs of $h$,

$$\int_I\phi(s+h g(s))\,ds=\int_R\phi(p_h)\,d\mathcal H^1\ge\int_I\phi(s)\,ds.$$

Equality holds at $h=0$. Boundedness of $g$ justifies differentiation, giving $\int_I g(s)\phi'(s)\,ds=0$. The identity extends to signed smooth compactly supported tests by subtraction of a nonnegative cutoff times a constant. Hence $g$ is a.e. constant $b$ on the connected interval $I$, and $R$ agrees up to a length-null set with the horizontal segment $[(t,b),(2d,b)]$.

**The endpoints.** Projected length-null sets have Lebesgue measure zero for each $p_h$. If $b\ne0$, take $h$ of the opposite sign with $|h|$ sufficiently small. The essential right endpoint of $p_h(R)$ is $2d+hb<2d$, and $\max p_h(E)\le t+|h|\max_E|v|<2d$. An interval just to the left of $2d$ is missed up to measure zero, contradicting opacity. Therefore $b=0$. If $d<t<2d$, the only point of $E$ at $u=t$ is its outer horizontal endpoint $(t,\sigma d)$ for $\sigma=\pm1$. Choose sufficiently small $h$ with $h\sigma<0$. From the explicit tree, $\max p_h(E)=\max\{t+h\sigma d,d+|h|d\}<t$. The remnant begins at $t$, leaving a positive gap. If $t=2d$, then $R$ has length zero and the same tilt leaves an interval missing just below $2d$. Both cases contradict opacity. This leaves $t=d$, exactly the claimed configuration.

## Relation to earlier work

Kawohl's optimality theorem for interior barriers with at most two components is summarized by Dumitrescu, Jiang and Tóth in [Computing Opaque Interior Barriers à la Shermer](https://doi.org/10.1137/14098805X). The October 2026 [Mantis Discovery preprint](https://kellislab.github.io/MantisDiscovery/research/opaque-sets-reach-bounds/) already rules out suboptimal-length competitors with three corners in one component as part of a broader classification, and allows projection gaps. The single prescribed direction above, the outward-contact criterion, and the equality argument are the specific statements proved here. Full equivalence or priority is unverified. The argument leaves open barriers with dispersed corner components. It gives no improvement to the unrestricted numeric lower bound.
