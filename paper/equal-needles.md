# An exact reduction to disjoint segments of equal length

Let $Q=[0,1]^2$, let $b$ be its unrestricted rectifiable barrier infimum, and put $\Lambda=\sqrt2+\sqrt6/2$. A *needle* is a closed segment. A finite family is *robustly opaque* if every line meeting $Q$ strictly separates the endpoints of some needle. This requires a transverse crossing in the relative interior, including for lines supporting $Q$.

**Theorem.** For every $\epsilon>0$, for all sufficiently small prescribed dyadic lengths $h=2^{-m}$, there exists a robustly opaque family of pairwise disjoint needles, each of length exactly $h$, whose total length is less than $b+\epsilon$. Their centers and unit direction vectors can be rational. If $\beta_h$ is the least total length of such a robust family, with real data allowed and value $+\infty$ if there is none, then

$$
\beta_{h/2}\le \beta_h,\qquad \lim_{m\to\infty}\beta_{2^{-m}}=b.
$$

Consequently a strict counterexample to the classical construction exists if and only if the finite decision problem below answers yes for some dyadic scale. In that event it answers yes at every finer scale. The proof gives no scale at which a negative answer would certify the unrestricted optimum.

Provan, Brazil, Thomas and Weng studied an earlier discretization using point goalies whose distance neighborhoods intercept every line. Here each segment must itself meet the line, and the approximation preserves total segment length in the limit. [Minimum Opaque Covers for Polygonal Regions, section 3](https://arxiv.org/abs/1210.8139)

## 1. Producing separated segments and transverse crossings

Start with a finite segment barrier of summed length $L<b+\epsilon/4$. The approximation argument in [the component reduction, section 4](component-reduction.md) supplies one from any finite-length rectifiable competitor with arbitrarily small excess. Remove overlaps, split at intersections, and subdivide as desired. The resulting finite straight graph has a vertex set $V$. Its edges meet only at shared endpoints. Isolated points can be discarded because a finite union of point pencils cannot cover the open set of secants missed by a finite union of closed segments. A missed tangent line also admits a nearby missed interior secant.

Around each $v\in V$ choose a tiny convex polygon with $v$ in its interior. Choose the polygons in disjoint disks avoiding nonincident edges. Choose their sides nonparallel to the incident edges to ensure finite intersections. Mark all polygon vertices and all intersections of its boundary with original edges. Split the boundary at all its marks. A line through $v$ cuts its polygon in a nondegenerate chord. If at least one end of the chord is unmarked, the line crosses the relative interior of a polygon piece transversely. The remaining lines through $v$ belong to the finite list of lines joining two distinct marks. For each exceptional line add a tiny transversal segment crossing it in the interior. Its center can be chosen far enough along the line to avoid the entire previous construction and the other transversals. The total perimeter of all polygons and the total length of the extra transversals can together be made less than $\epsilon/4$.

Every line meeting $Q$ now crosses the relative interior of a designated piece transversely. Lines through $V$ have the polygon or transversal witnesses just constructed. A line avoiding $V$ meets an original edge in its relative interior and crosses it transversely, since a collinear line contains its endpoints. In this argument the original edges are **not** split at polygon marks. The polygon pieces are split there instead.

For a unit normal $n$, offset $t$ and piece $e$, write $[a_e(n),b_e(n)]=n\cdot e$. The function

$$
M(n,t)=\max_e\min\{t-a_e(n),b_e(n)-t\}
$$

is continuous and strictly positive on the compact space of oriented lines meeting $Q$. Write $\rho=\min M>0$. Moving all endpoints by at most $\rho/2$ keeps every line crossing some piece strictly. Trim a positive, sufficiently small amount from both ends of each piece. The original edges separate at $V$, and the polygon pieces separate from one another and from the original edges at their marks. The transversals were already disjoint. The resulting closed segments are pairwise disjoint and have a strictly positive crossing margin.

Rational centers, positive rational lengths and rational unit directions approximate this family while preserving its margin, positive pairwise distances and length budget. Rational unit directions are dense by the rational parametrization of the circle. Denote the resulting segments by $[A_i,A_i+\ell_i u_i]$, where $u_i$ is a unit vector. Take the perturbations small enough that their summed length $L_1$ is less than $b+3\epsilon/4$.

## 2. A common prescribed length

Use the positive minimum margin $\rho$ of the last family, and put $c=2\rho/\max_i\ell_i>0$. Each test line admits a witness $i$ with projection margin at least $\rho$. For this witness $|n\cdot u_i|\ge c$ since its projected interval has length at least $2\rho$.

Choose rational $0<\eta<1$ sufficiently small that $L_1/(1-\eta)<b+\epsilon$. For a prescribed $h$, set $d=(1-\eta)h$. For each $i$, start with equal length-$h$ intervals in the axial coordinate of its segment, starting at $0,d,2d,\ldots,(M_i-1)d$, where $M_i=\lceil\ell_i/d\rceil+1$. Their union covers $[0,\ell_i]$, consecutive intervals overlap by $\eta h$, and the final interval extends at most $2h$ beyond the original segment. Translate each interval onto a distinct parallel line by a rational offset of magnitude less than $\tau$ in the direction $u_i^\perp$. Choose $2\tau<c\eta h$ and $\tau<\rho/2$. For each witness normal the neighboring projections still overlap strictly, since before translation their overlap is at least $c\eta h$. The outer ends of the projected union change by at most $\tau$ relative to the unshifted row. The target offset, originally at distance at least $\rho$ from both ends of the original projection, therefore lies strictly inside a projected needle. This proves robust opacity.

Needles in a row lie on distinct parallel lines. For all sufficiently small $h$, rows belonging to different original segments are disjoint by their positive separation. All endpoints are rational and the total length obeys

$$
\sum_i M_i h \le \frac{L_1}{1-\eta}+2h\,\#\{i\}<b+\epsilon
$$

when $h$ is sufficiently small. This proves recovery at every sufficiently fine dyadic scale.

## 3. Exact dyadic refinement

Given any finite robust disjoint family at length $h$, take its minimum crossing margin $\rho>0$ and $c=2\rho/h$. In each axial coordinate $[0,h]$, for small $0<\delta<h/2$, place length-$h/2$ children on $[\delta/2,h/2+\delta/2]$ and $[h/2-\delta/2,h-\delta/2]$. Translate the two children to distinct parallel lines by offsets of magnitude less than $\tau$. Choose $2\tau<c\delta$ and $\delta/2+\tau<\rho$. On a witness normal their projections overlap strictly, and their two outer ends lose at most $\delta/2+\tau$ of the parent projection. The original test offset is therefore strictly covered. Keeping $\tau$ small preserves separation between children of different parents. The total length is unchanged. This proves monotonicity. The lower bound $\beta_h\ge b$ and section 2 imply convergence. At each feasible scale the infimum is attained as a length value because the attainable values belong to $h\mathbb N$.

## 4. What one finite computation decides

For a specified $h$, enumerate $1\le N\le\lceil\Lambda/h\rceil-1$. Ask for $N$ centers and unit directions, use their endpoints at distance $h/2$ from each center, and impose pairwise disjointness. Require that for every unit normal $n$ and all $t$ between the smallest and largest projections of the four square vertices, some needle's endpoints $p,q$ obey

$$
(n\cdot p-t)(n\cdot q-t)<0.
$$

This is a finite system over the real closed field with algebraic constants. Segment disjointness is also a real-closed-field condition, for instance by excluding equality between the two affine parametrizations on $[0,1]^2$. Quantifier elimination decides it. Feasibility over the reals suffices, and the strict crossing margin and positive pairwise separation permit rational centers and rational unit directions in every feasible case.

**A finite test for robust opacity.** Let $E$ consist of the four square vertices and the $2N$ needle endpoints. It suffices to test the lines through all pairs of distinct points of $E$. For each such line meeting $Q$, require some needle to have its endpoints strictly on opposite sides.

To prove sufficiency, write a line as the zero set of $f(x,y)=ax+by+c$. Suppose robust opacity fails at a line $f=0$. For each needle, assign both endpoints a common weak sign consistent with $f$. Assign a weak sign to each square vertex as well, choosing at least one positive and one negative sign. This is possible because the line meets $Q$; a zero vertex may take either sign, including when the line supports $Q$. Repeated points can carry more than one sign constraint. The affine functions respecting all the assigned weak signs form a nonzero closed polyhedral cone in coefficient space $\mathbb R^3$. Its lineality is trivial since an affine function vanishing at all four square vertices is zero. It therefore has an extreme ray. On this ray at least two linear constraints have linearly independent active normals: otherwise a small two-sided perturbation orthogonal to all active normals would contradict extremality. Their point vectors $(x,y,1)$ come from distinct points of $E$. The nonzero affine function on the ray vanishes at those two points, so defines their line. The assigned corner signs ensure it still meets $Q$, and the assigned endpoint signs prevent any needle from strictly crossing it. Thus a failing critical pair exists, including in degenerate configurations.

For $p,q\in E$ distinct the sign of $\det(q-p,z-p)$ gives the side of the line through $p,q$ containing $z$. There are $O(N^2)$ candidate pairs and $O(N^3)$ sign tests overall, of degree at most four if the two endpoint determinants are multiplied. This gives an existential decision formula without variables for the test lines. At a given $h$ it even suffices to test exactly $N_{\max}=\lceil\Lambda/h\rceil-1$ needles whenever $N_{\max}\ge1$: any feasible smaller list can be padded with disjoint needles of the same length far from its existing segments. The padded list still costs less than $\Lambda$.

Jones's projection bound gives $Nh\ge2$ for every opaque family. Thus the equal-needle normal form readily produces families with arbitrarily many components both near the infimum and, conditionally, below $\Lambda$ if it can be improved. Removing redundant needles from a finite family leaves at least $2/h$ necessary components when redundancy is tested by deletion until no further deletion preserves opacity. An explicit cutoff sufficient for an arbitrary strict improvement remains open. Proving one would turn the dyadic hierarchy into a single finite test.
