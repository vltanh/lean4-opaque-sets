# An explicit spatial bound for five half-unit segments

Let $Q=[-1/2,1/2]^2$. If five closed segments of length $1/2$ meet every line through $Q$, their five midpoints have Euclidean norm strictly less than $64$. This applies even if the segments intersect one another and includes ordinary opacity with nontransverse hits.

**Removing a distant segment.** Suppose one midpoint $c$ has norm at least 64. A line with unit normal $n$ meeting both that segment and the square must have
$$
 |n\cdot c|\le A=1/\sqrt2+1/4.
$$
Modulo sign its possible normals lie in an angular interval of halfwidth at most $\arcsin(A/64)<t=\arctan(1/64)<1/64$. Indeed $A<0.96<64/\sqrt{4097}$. Consider the pairs of orthogonal unit normals obtained by rotating both diagonal normals through $+t$ and $-t$. The four tested directions alternate gaps of $2t$ and $\pi/2-2t$ on the projective angle circle. The distant segment can contribute to at most one, so at least one entire pair of orthogonal projections is covered by the other four segments alone. In this frame the projected square has width $w=\sqrt2\cos t$ on each axis.

**Four nearly extremal projections.** Write $u_i$ for the four unit tangents. If $n_1,n_2$ are the selected normals, the quantities $|n_1\cdot u_i|+|n_2\cdot u_i|=\sqrt2\cos\phi_i$ use the distance $\phi_i$ from a tangent to the nearest rotated square side direction. The four segments cover width $w$ in both projections. Hence $\sum_i\cos\phi_i\ge4\cos t$, so each tangent, after an orientation choice, is within Euclidean distance $2t$ of a unit vector in a rotated square side direction. This follows from $2(1-\cos\phi_i)\le8(1-\cos t)\le4t^2$.

Every projected segment length on each frame axis is therefore within $t$ of $s=1/(2\sqrt2)$. On either axis the sum of the four interval lengths exceeds $w$ by at most $e=\sqrt2 t^2$, since the total excess on both axes is at most $2\sqrt2(1-\cos t)$. Each interval has length at least $s-t>e$, so none can lie wholly outside the square projection and none can be contained in another. Therefore the left and right endpoints occur in the same order. The four intervals overlap consecutively or touch. The overhangs at both ends plus the overlaps between all consecutive intervals sum to the projection excess, at most $e$. These statements also follow by deleting any redundant interval, which would sacrifice more length than the excess.

Let an interval have rank $k=0,1,2,3$. For $k=0,1$, start at the square's left support and sum the previous interval lengths and half the current length, subtracting the left overhang and intervening overlaps. For $k=2,3$ use the right support instead. Its midpoint differs from the ideal grid value $g_k=(2k-3)/(4\sqrt2)$ by at most
$$
 (3/2)t+e+(\sqrt2-w)/2\ \le\ (3/2)t+(5\sqrt2/4)t^2.
$$
Apply this to both coordinates. In the rotated frame each midpoint is thus close to a grid point $(g_i,g_j)$, using each coordinate rank once. All such grid points have norm at most $3/4$. Returning the grid to the unrotated square costs at most $(3/4)t$ in center displacement. Each endpoint is a quarter unit along its tangent, so matching that tangent to the final unrotated square side costs at most $(1/4)(2t+t)$. The Euclidean distance from every endpoint to its matched ideal endpoint is less than
$$
 (3\sqrt2/2+3/2)t+(5/2)t^2 <1/16 .
$$
The same bound holds in the sup norm.

**Checking the templates.** Work in Cartesian coordinates scaled by 4. The square is $[-2,2]^2$. The four ideal midpoints are $(i-j,i+j-3)$, with $i=0,1,2,3$ and $j$ a permutation of the four ranks. Each segment extends one scaled unit horizontally or vertically on each side of its midpoint. There are $24\cdot16=384$ templates.

For each template we find two lines whose normals are at least $45^\circ$ apart modulo sign. Each line meets the square and stays at sup-norm distance at least $1/16$, in original units, from all four ideal segments. The [exact finite check](../tools/check_half_needle_localization.py) uses twelve integer normals $(1,0),(0,1),(1,\pm1),(1,\pm2),(2,\pm1),(1,\pm3),(3,\pm1)$. For each normal it projects the segments, finds the largest uncovered interval in the square projection, and takes its midpoint. The sup-norm clearance is at least the interval length divided by $8(|a|+|b|)$, including the factor four for the coordinates. For two normals $v,z$, the exact angle test is $2\det(v,z)^2\ge\|v\|^2\|z\|^2$. The least certified two-line clearance over all 384 templates is $1/16$.

Both lines still miss the actual four segments by the strict endpoint perturbation estimate. The fifth segment can meet lines through the square in an interval of directions of length less than $2t<\pi/4$, so it misses at least one of these two lines. This contradiction proves the bound.

The endpoint coordinates in the centered frame are consequently bounded in absolute value by $64+1/4$. The estimate localizes the five-segment search. The arrangements with all five midpoints inside this disk remain to be decided.
