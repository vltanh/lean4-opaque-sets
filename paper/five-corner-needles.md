# Excluding short segments near the square

Take the unit square centered at the origin and let $Q_\delta=[-1/2-\delta,1/2+\delta]^2$.

1. If a barrier consists of at most five straight segments contained in the square, at least one segment has length strictly greater than $13/25=0.52$. More generally, the same holds if four segments of length at most $13/25$ point inward from the four corners and the remaining segment, also of length at most $13/25$, may lie anywhere in the plane.
2. No barrier made of five segments of length at most $1/2$ is contained in $Q_{3/500}$. Thus every solution at the first nontrivial dyadic scale must extend more than $0.006$ beyond at least one side. Both assertions apply to ordinary opacity, allowing tangencies and overlaps.

The proof uses an [exact rational certificate](../tools/check_five_corner_needles.py) for the following more general projection conditions.

## Enclosing the four segments at the corners

Suppose that, for each of the four corners $C_i$, the projection of one segment onto each tested unit normal $n$ lies in the projection of an inward segment from $C_i$ of length $L$ enlarged by $e\|n\|_1$ at both ends. The direction of the inward segment is unknown, and the four directions may be chosen independently. Suppose a fifth segment of unknown midpoint and direction has length at most $H$. The two parameter triples ruled out are

$$
 (L,H,e)=(13/25,13/25,0),\qquad
 (L,H,e)=(1/2+3\delta,\,1/2,\,\delta),\quad \delta=3/500 .
$$

For the first statement every corner of an interior barrier must be covered, since some supporting line meets the square only at that corner. A segment of length at most $13/25$ cannot cover two corners, and a segment contained in the square can contain a corner only at an endpoint (apart from singletons). One may extend each such segment inward to length $L$. If fewer than five segments were given, pad the list with unused segments. The free fifth segment may be anywhere.

For the second statement consider the corner translated and reflected to $(0,0)$, with the square in its positive quadrant. Some segment meets the line $x+y=0$. An endpoint $P$ on the side $x+y\le0$ has both coordinates at least $-\delta$ and hence at most $\delta$. Use this corner in place of $P$ and clamp the other endpoint to the square. Each endpoint moves by sup-norm distance at most $\delta$, so the new inward segment has length at most $1/2+2\sqrt2\,\delta\le L$. Its unextended projection approximates the old projection to within $e\|n\|_1$. The four chosen needles are distinct. Otherwise a single needle would have two points within Euclidean distance $\sqrt2\,\delta$ of two distinct corners, requiring length at least $1-2\sqrt2\,\delta>1/2$. This suffices even if only the four chosen segments satisfy the collar condition and the fifth is unrestricted.

## The finite certificate

Use the rational unit vectors $u(t)=((1-t^2)/(1+t^2),2t/(1+t^2))$ for $0\le t\le1$. Each closed arc between consecutive vectors $p,q$ lies in the triangle with vertices $p,q,(p+q)/(1+p\cdot q)$. The last point is the intersection of their two tangent lines. Coordinate reflections turn eight such arcs into direction ranges for an arbitrary inward segment at any corner. Sixteen arcs and their quarter-turns give 32 ranges for the free unoriented segment. The 48 tested normals consist of 24 directions in the first quadrant and their quarter-turns. All parameter lists are specified by integers in the certificate.

Fix a choice of the four inward arcs. For each normal $n$, project the corner and the three extreme possible ends from the triangular enclosure. Enlarge the resulting interval by $e\|n\|_1$ on each side. These four closed intervals enclose every possible contribution by the four corner segments. Remove them from the square projection. If any uncovered offsets remain, let $l_n$ be their infimum and $h_n$ their supremum. A fifth closed segment must span both $l_n$ and $h_n$.

For a fifth orientation arc with triangle of unit tangent candidates $T$, set
$$
 r_n=(H/2)\max_{u\in \mathrm{vertices}(T)}|n\cdot u|.
$$
A necessary condition on its midpoint $m$ is $h_n-r_n\le n\cdot m\le l_n+r_n$ for each applicable normal. The certificate rejects a box immediately if $h_n-l_n>2r_n$ for any normal. Otherwise it intersects all the strips by rational polygon clipping.

For clipping it suffices to consider $m\in[-64,64]^2$. The certificate checks that the absolute values of all possible strip offsets are less than 1 and that every pair of distinct tested normals has absolute determinant at least $1/32$. If two nonparallel strips occur, a nonempty intersection is bounded and has a vertex at the intersection of two nonparallel boundary lines. Cramer's rule bounds each coordinate there by $2/(1/32)$. With a single strip one may take a nearest point to zero, and with none take the origin. Thus this auxiliary bounding box places no location assumption on the fifth segment.

Independent reflections of the square in its two axial symmetry lines permute the four corner arcs and preserve their local angle parameters. One representative of each of these orbits suffices because the fifth segment's full set of directions is tested at every representative. Every case is eliminated in both parameter configurations. All interval and clipping arithmetic uses integers or rational numbers.
