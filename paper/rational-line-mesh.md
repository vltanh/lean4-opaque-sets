# Explicit finite line tests and spatial bounds for equal-length segments

Let $Q=[-1/2,1/2]^2$ and let $0<h\le1$. A list of $n\ge1$ segments of length at most $h$ may include overlaps and segments outside $Q$. A line counts as blocked if it meets one of the closed segments.

## A predetermined line test with a guaranteed repair

Fix a rational $0<\eta\le1$. Define positive integers
$$
M=\lceil48n/\eta\rceil,\quad R_i=4M^i,\quad
A=\lceil16(n+1)R_n/\eta\rceil,\quad J=\lceil4/\eta\rceil .
$$
Choose the following rational normal directions:
$$
(1,k/A),\quad(k/A,1),\qquad -A\le k\le A,\quad k\in\mathbb Z.
$$
Use the diagonal directions only in the first chart. For each of these $4A$ directions with normal $v$, split the projection interval $v\cdot Q$ into $J$ equal subintervals and take the line at each midpoint. The resulting family $F$ consists of exactly $4AJ$ rational interior secants and is invariant under every symmetry of the square.

**Theorem.** If $n$ segments of length at most $h$ hit every line in $F$, there is an ordinary opaque barrier for the entire square, composed of at most $3n$ segments, of summed length at most $nh+6n\eta$.

For a proof, there are $n+1$ disjoint half-open radial intervals $[R_i,R_{i+1})$, for $0\le i\le n$, so one contains no segment midpoint radius. Call the midpoints of norm less than $R_i$ the inner group. All other midpoints have norm at least $R_{i+1}$. For an outer segment with midpoint $c$, any line with unit normal $u$ hitting both it and $Q$ must satisfy $|u\cdot c|\le1+h/2\le3/2$. On the circle of unoriented normal angles this restricts $u$ to an arc of length $2\arcsin(3/(2|c|))\le6/|c|$, using $\arcsin x\le2x$ for $0\le x\le1/2$. The union of the forbidden outer arcs has total length at most $6n/R_{i+1}$.

The rational grid of normal angles has mesh at most $1/A$ since $\arctan$ is 1-Lipschitz on $[-1,1]$ and the two charts cover all angles modulo $\pi$. Enlarge each forbidden arc by $1/A$ at each end. The enlarged union has length at most $6n/R_{i+1}+2n/A<\pi$. From any given angle one can reach a point outside this union by moving at most its total length plus an arbitrarily small amount. Moving to the nearest grid angle yields one outside every original forbidden arc, at angular distance at most
$$
6n/R_{i+1}+(2n+2)/A .
$$
If there are no outer midpoints, take a nearest grid angle directly.

For an arbitrary target line meeting $Q$ at $q$, choose that nearby grid unit normal $u'$ and the tested offset closest to $u'\cdot q$. The distance in offset is at most $\operatorname{diam}(Q)/(2J)<1/J$. This tested line hits some inner segment at a point $p$, because outer segments cannot hit it. Thus $|u'\cdot(p-q)|<1/J$. The angular displacement bound and $|p-q|\le R_i+3/2\le2R_i$ give
$$
\operatorname{dist}(p,\ell)\le 12n/M+4(n+1)R_n/A+1/J<\eta .
$$
Here unit normals are chosen with the smaller unoriented angle between them, so their Euclidean difference is at most that angle.

For each inner segment take the rectangle formed by enlarging its axial coordinate by $\eta$ at both ends and its transverse coordinate by $\eta$ on each side. Connect the two transverse end sides by the central axial segment. The resulting three segments have length equal to the original length plus $6\eta$. Their union is connected with convex hull the rectangle, so it meets every line meeting the rectangle. The closed $\eta$-neighborhood of the original segment lies inside the rectangle. The distance estimate therefore gives the stated opaque barrier.

## Exact certificate without unknown geometry

For any finite rational line list $F$ and rational $h$, deciding whether $n$ segments of length at most $h$ can hit all its lines needs only finite enumeration and rational arithmetic. For each sublist $S\subseteq F$, give its lines affine equations $f_\ell=0$. For every sign choice $\sigma\in\{-1,1\}^S$, form the two rational closed polyhedra
$$
P_\sigma=\{p:\sigma_\ell f_\ell(p)\ge0\ \text{for all }\ell\in S\},
\qquad P_{-\sigma}=\{q:\sigma_\ell f_\ell(q)\le0\ \text{for all }\ell\in S\}.
$$
A single segment hits every line of $S$ exactly when its endpoints lie in such an opposite pair, since zeros allow either side. Skip empty polyhedra. The least squared length is the minimum squared distance between those pairs. For a nonempty pair, $P_\sigma-P_{-\sigma}$ is a closed rational polyhedron by linear elimination. Its point nearest the origin is rational: it is the orthogonal projection of zero onto the rational affine hull of the minimal face containing it. This also gives a finite computation by enumerating faces, including the full polyhedron. The squared distance is therefore rational, even for unbounded pairs. At most $n$ segments of length at most $h$ suffice if and only if $F$ is the union of at most $n$ sublists whose squared distance is at most $h^2$.

At a dyadic length $h=2^{-j}$ put $n=\lfloor\Lambda/h\rfloor$ for $\Lambda=\sqrt2+\sqrt6/2$. Choose rational $\eta>0$ with $nh+6n\eta<\Lambda$. The inequality is strict because $\Lambda$ is irrational. A successful finite line test yields an actual shorter opaque barrier by the theorem, even if the sampled segments lack opacity in other directions. An unsuccessful test excludes opaque lists of at most $n$ length-$h$ segments. By the [equal-length approximation theorem](equal-needles.md), any unrestricted strict improvement makes the test succeed at every sufficiently fine dyadic scale. These preselected tests are enormous, and there is no bound here on the required dyadic scale. The bound on segment count at each scale is essential in view of the [finite-direction theorem](finite-directions.md).

One explicit rational tolerance is $\eta=h^4/(2000n)$. Indeed $P(x)=4x^4-28x^2+1$ vanishes at $\Lambda$ and has no rational root, since its squared roots are $7/2\pm2\sqrt3$. With $s=2^j$ and $r=n/s\in[2,3]$, the nonzero integer $s^4P(r)$ gives $|P(r)|\ge h^4$. The derivative satisfies $|P'|\le264$ on $[2,3]$, so $\Lambda-r\ge h^4/264>6n\eta$. As $h^{-1}$ is of order $n$, the resulting mesh has $n^{O(n)}$ lines and their rational coefficients have $O(n\log(n+1))$ bits. These estimates bound each finite stage explicitly.

The [finite-line transversal algorithm](line-transversals.md) constructs a polynomial-size catalogue of single-segment choices for any supplied line list and then solves a finite set cover. The [mesh generator](../tools/square_line_mesh.py) prints the size of a dyadic stage by default. Its explicit emission mode supplies an array of rational line equations in the checker’s input format.

## Adaptive construction of a certificate

The [adaptive solver](../tools/adaptive_square_lines.py) begins with the extremal and central midpoint offsets in four mesh directions. It asks for $n$ segments hitting the current line list. An infeasible list is an independently replayable certificate. For a feasible list, select the empty annulus above. Construct rational frames on its inner segments using an axial expansion and transverse half-width of common length $d$ with $0.99\eta<d<\eta$. For a nonzero rational displacement $v$, rational multiples $tv$ and $tv^\perp$ with this length exist by density of the rationals. Refining a rational upper bound on $|v|$ computes one. For a singleton use the horizontal and vertical axes. The total frame length is at most $nh+6n\eta<\Lambda$. Checking these rational frames for ordinary opacity either certifies an explicit shorter barrier or returns a rational line $\ell$ meeting $Q$ and missing the frames. The line then misses their rectangular hulls because each frame is connected. Its distance from each original inner segment exceeds $0.99\eta$.

Write each unnormalized mesh normal as $v=(A,k)$ or $(k,A)$. Retain normals with $4|v\cdot c|>9A$ for every outer midpoint $c$. A retained normal cannot allow an outer hit, since $|v|\le\sqrt2A$ and $9/(4\sqrt2)>3/2$. The excluded grid angles for any one center lie in the continuous arc $|u\cdot c|\le9/4$ for unit normals $u$, of length at most $9/R_{i+1}$. Thus the closest retained normal to that of $\ell$ lies at angular distance at most $9n/R_{i+1}+(2n+2)/A$, by the same arc argument as before. No enumeration of the angular grid is needed. For each chart and each center the excluded integer indices form a single interval defined by two rational linear inequalities. In each remaining interval a closest index is an endpoint or one of the integers bracketing the target slope in that chart. Comparing squared normalized dot products selects a closest direction exactly.

Take a rational $q\in\ell\cap Q$ and the closest midpoint offset in the retained direction to its projection. If the resulting mesh line hit an inner segment at $p$, the estimate above with the larger arcs would give
$$
\operatorname{dist}(p,\ell)\le18n/M+4(n+1)R_n/A+1/J\le7\eta/8,
$$
contradicting the frame clearance. Hence the new line misses every candidate segment. Add it and its square symmetries to the list. At least one previously untested line is added at every such iteration, and all are in the fixed finite mesh. With unbounded time this gives termination at each individual scale. A capped run returning `unresolved` has established neither exclusion nor a shorter barrier. This method can stop with a genuine repaired barrier even before deciding feasibility for the entire unrepaired mesh.

## Confinement at the same total length

For a full barrier made of $n$ segments of **exactly** length $h\le1$, there is an ordinary opaque barrier of at most $3n$ segments in the disk of radius $4\lceil100n/h\rceil^n+2$ centered at the origin, of total length at most $nh$.

Use the same empty annulus with $M=\lceil100n/h\rceil$. If all centers are inner, the given barrier already lies in the disk. Otherwise let $p_0>0$ be the number of outer centers. The outer direction arcs have total length at most $6p_0/R_{i+1}$. Given a line through $q\in Q$, rotate it about $q$ to a direction outside these arcs, by at most that length plus an arbitrarily small amount. The rotated line must hit an inner segment. By compactness of the finite inner union, taking a limit of such hits shows that the original line comes within $\eta_0=12p_0/M$ of that union. The three-segment rectangle construction now costs at most
$$
(n-p_0)(h+6\eta_0)\le(n-p_0)h+72np_0/M\le nh.
$$
All new endpoints have norm less than $R_i+h/2+2\eta_0<R_n+2$. This gives an explicit spatial bound independently of any deficit below $\Lambda$. The replacement can have unequal lengths and a larger number of segments.
