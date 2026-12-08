# The exact minimum for two straight segments

For the closed unit square, the minimum total length of an opaque barrier made of at most two straight segments anywhere in the plane is $2\sqrt2$. The two diagonals are the unique minimizing pair as sets. A barrier meets every affine line meeting the square.

The proof uses the following replacement for any compact convex planar body $K$ with nonempty interior. If two straight segments block $K$, they have translations of the same lengths and directions which intersect and still block $K$. Neither the input nor the translated segments need lie in $K$.

**Clamping the two offsets.** Parallel or degenerate segments cannot block a body of positive area. Lines parallel to the common direction (or to the nondegenerate segment) have a nontrivial interval of offsets hitting the body, and all but finitely many miss both segments. For two nonparallel segments, apply an invertible affine coordinate change so that one is $[0,1]\times\{b\}$ and the other is $\{a\}\times[0,1]$. An invertible affine map preserves which lines meet which sets.

Opacity implies $K$ is contained in the convex hull of the two segments: a point outside that compact hull has a line through it that strictly misses the hull. It also implies $K\subseteq[0,1]^2$. For a point $(x,y)\in K$ with $x\ne a$, the vertical line through it must meet the horizontal segment, so $x\in[0,1]$. Similarly $y\in[0,1]$ when $y\ne b$. The interior of $K$ minus the two exceptional lines is dense in $K$, which proves the closed containment.

Let $a',b'$ be $a,b$ clamped to $[0,1]$. Every point in the original convex hull admits coordinates
$$
x=(1-\lambda)X+\lambda a,\qquad
y=(1-\lambda)b+\lambda Y,\qquad
X,Y,\lambda\in[0,1].
$$
For each fixed $\lambda$, the interval $[\lambda a,1-\lambda+\lambda a]$ intersected with $[0,1]$ is contained in $[\lambda a',1-\lambda+\lambda a']$. If $a<0$ its clipped left endpoint is at least zero and its right endpoint is at most $1-\lambda$. For $a>1$ its left endpoint is at least $\lambda$ and its clipped right endpoint is at most one. The same interval inclusion holds for $y$ with $b'$ and the complementary weight $1-\lambda$. Thus a point of $K$ has a representation at the same $\lambda$ using the clamped offsets and some $X',Y'\in[0,1]$. This proves that the hull of the translated segments contains $K$. They intersect at $(a',b')$, hence their projection is an interval in every direction. They block their whole convex hull.

**Area and equality.** Return to Euclidean coordinates and write $v,w$ for the full segment vectors. The hull of two intersecting segments has area $|\det(v,w)|/2$. In the normalized coordinates this follows by dividing the hull at the intersection into four triangles, allowing zero-area pieces. The four areas total $1/2$. The inverse affine map scales area by $|\det(v,w)|$. Therefore any such pair blocking a unit square obeys
$$
1\le \tfrac12|\det(v,w)|\le\tfrac12|v||w|
\le\tfrac18(|v|+|w|)^2.
$$
The two square diagonals are connected, have the square as their hull and have summed length $2\sqrt2$.

If equality holds, the translated hull contains the square and has its same area. The hull equals the square because the hull of a square and any outside point has greater area. Its four vertices must be the four endpoints. Two segments with these endpoints that meet must be the diagonals, so their intersection is the midpoint of each. In the normalized coordinates the intersection is $(a',b')=(1/2,1/2)$. Clamping takes a number to $1/2$ only if it was $1/2$ originally. Thus neither initial segment moved, proving uniqueness in the original placement.

For comparison, the usual unrestricted square candidate of length $\sqrt2+\sqrt6/2$ has a three-armed tripod and a fourth straight segment. It has two connected components. The result above concerns two individual straight segments. The classical constructions and the interior two-component theorem are described by [Dumitrescu and Jiang](https://arxiv.org/abs/1311.3323).
