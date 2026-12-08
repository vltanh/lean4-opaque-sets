# An unrestricted lower bound of 2.003012 for the unit square

**Theorem (proof draft).** Every measurable countably $1$-rectifiable set meeting every line through the unit square has Hausdorff length at least $2.003012$. Components may lie anywhere in the plane. The [previous estimate of 2.002207](square-lower-bound.md) charged the same amount for every offset in a corner interval. Here three disjoint intervals are treated separately. Each has its own pair of corner regions, its own crossing angle, and offset weights determined by the cost of supplying that projection from outside the regions.

## Three bands on each diagonal

Use $Q=[-1/2,1/2]^2$, $R=1/\sqrt2$, $u=(x+y)/\sqrt2$ and $v=(-x+y)/\sqrt2$. Put $B=.7690$. All decimals denote rationals. For band $j$, take the following values and set $d_j=\lambda_j m_j$, $\mu_j=B/d_j$.

| Band $[l_j,h_j]$ | $\tan(k_j/2)$ | $m_j$ | $c_j$ | $\lambda_j$ |
|---|---:|---:|---:|---:|
| $[.3900,.4903]$ | .31919 | .01324 | .21687 | 1.1840 |
| $[.4903,.5795]$ | .24819 | .03079 | .37035 | 1.0915 |
| $[.5795,R]$ | .16474 | .06462 | .52985 | 1 |

Inside the radius-$R$ disk take the following region associated with the positive $u$ target:
$$
 l_j\le u\le h_j,\qquad u\sin k_j-|v|\cos k_j\ge m_j/2 .
$$
Rotate by successive right angles for the other three signed coordinates. The largest possible transverse coordinate in a region is bounded by $w_j=(h_j\sin k_j-m_j/2)/\cos k_j<.3900$. Consequently a region's material can supply projection of positive length only to its own target among the twelve targets. Split the segment list at the region boundaries, the circle and all offset levels used below. Assign a shared band boundary to just one adjacent band (the upper band, for definiteness). Its projection on the shared axial level has zero length. Region pieces are hence partitioned even when contained in a boundary line.

For a tangent direction $\theta$, put $p(\theta)=1-\cos\phi$, where $|\phi|\le\pi/4$ is its distance to the nearest horizontal or vertical direction. Let $a_i$ denote the diagonal axis for corner $i$, modulo $\pi$. Write $W_{ji}$ for the total in region $(j,i)$ of segment length times $\max(0,\sin(d_\pi(\theta,a_i)-k_j))$, with $d_\pi$ the acute unoriented angular distance. Put $V_{ji}=\min(m_j,W_{ji})$. Two inputs come from [Tanaka's pinned revision](https://github.com/truth-mines/planar-opaque-set-bounds/tree/e8b63244eae652bdfc34d297c5c00a1f73c2118e).

- The orientation inequality reads $c_j|\cos(\theta-a_i)|\le\max(0,\sin(d_\pi(\theta,a_i)-k_j))+\mu_jp(\theta)$. The [arithmetic certificate](check_weighted_caps.py) checks its hypotheses separately in every band. [Orientation lemma](https://github.com/truth-mines/planar-opaque-set-bounds/blob/e8b63244eae652bdfc34d297c5c00a1f73c2118e/PlanarOpaqueSets/UnitSquare.lean#L398)
- The asymmetric weighted crossing lemma gives integrated overlap at least $\lambda_jV_{ji}V_{ji'}/(2R)$ for an opposite pair $i,i'$ within band $j$. In its positive $u$ region the endpoint-angle projections $u\sin k_j+v\cos k_j$ and $-u\sin k_j+v\cos k_j$ are at least $m_j/2$ and at most $-m_j/2$, respectively. The inequalities reverse in the negative region, supplying the required separations $m_j$ in opposite orders. Distances between opposite points are at most $2R/\lambda_j$, by the disk restriction for $\lambda_j=1$ and the certified inequality $\lambda_j^2(h_j^2+w_j^2)\le R^2$ for the other two bands. The same argument applies after a right-angle rotation. These are the separation, distance and weight hypotheses of the general crossing lemma used in the [square crossing proof](https://github.com/truth-mines/planar-opaque-set-bounds/blob/e8b63244eae652bdfc34d297c5c00a1f73c2118e/PlanarOpaqueSets/UnitSquare.lean#L1206).

## Combining the crossings without charging material twice

Choose a nonnegative step function $f_j\le c_j$ on each band, with $\int f_j\ge m_j$. Its exact construction is below. For each signed target let $e_{ji}$ be its weighted projected length supplied, with multiplicity, by pieces outside all twelve regions. Write $P_{ji}$ for the region's length integral of $p$. Opacity covers every offset, and no other region can supply this target. The orientation inequality therefore gives
$$
 V_{ji}\ge(m_j-e_{ji}-\mu_jP_{ji})_+ .
$$

Let $L$ be total segment length and $\delta=L-2$. The two diagonal width inequalities imply $\int p\,d\ell\le\delta$. At a point of an exterior piece let $D$ be half the integral of $|\cos(\theta-\alpha)|$ over normal angles $\alpha\in[0,\pi)$ where that point projects outside the square's shadow. At each angle the square's shadow lies in the union of the full region projections and the exterior projections clipped to the square. For any collection of disjoint **lists of segments**, the sum of projected lengths minus the length of their union dominates the sum of the corresponding within-list losses. This follows from subadditivity of the length of the union of the lists' projected sets. Apply this inequality to the six lists, each consisting of two opposite regions of one band. Their angular intervals may overlap, since no segment is in two lists. Integrating as in the [constant-weight proof](square-lower-bound.md) gives
$$
 4R\delta\ge 4R\int_{\rm ext}D\,d\ell+
 \sum_{j}\lambda_j\bigl(V_{j1}V_{j2}+V_{j3}V_{j4}\bigr).
$$
Use $(m-x)_+(m-y)_+\ge m^2-m(x+y)$ and $d_j\mu_j=B$ to obtain
$$
 (4R+B)\delta\ge 2\sum_j\lambda_jm_j^2+
 \int_{\rm ext}(4RD+Bp)\,d\ell-\sum_{j,i}d_j e_{ji}.
$$
It remains to pay the final sum at each exterior point.

**Outside the disk.** The viewing-angle and disk lemmas in the [constant-weight proof](square-lower-bound.md) give a missing normal interval of length $.7$. Thus $D\ge1-\cos(.35)$. The sum of charges per unit of material is at most $\sqrt2\max_j d_jc_j$, since at most one band in each coordinate is active and the absolute direction cosines sum to at most $\sqrt2$. The certificate checks this cost is at most $4R(1-\cos(.35))$.

**Two active coordinates inside the disk.** By square symmetry suppose $u\ge l_i$, $v\ge l_j$. A symmetric missing interval of normals $(\sin z,\cos z)$, $|z|<A$, is obtained whenever
$$
 \tan A\le(l_i+l_j-R)/(R+|l_i-l_j|),\qquad A<\pi/4.
$$
Indeed the two corner-support inequalities have nonnegative coefficients on both coordinates, so it suffices to check their lower endpoints. The integral over this interval gives $D\ge1-\cos A$ for any tangent. For all six unordered band pairs, including equal pairs, the certificate checks $d_ic_i+d_jc_j\le4R(1-\cos A)$. This covers both charges.

## An exterior point serving a single target

Let $s$ be the lower endpoint of its offset slab in band $j$. Write $m=m_j$, $d=d_j$, $k=k_j$. By reflecting or rotating the square we may suppose $u\ge s$, $v\ge0$. Being outside its matching region implies $v\ge w=(s\sin k-m/2)/\cos k$. Choose $0\le A,H<\pi/4$ with
$$
 (R-s+w)\tan A\le s+w-R,\qquad (R+s-w)\tan H\le s+w-R .
$$
Take zero weight when $s+w\le R$. The normal angles $(\sin z,\cos z)$ for $-H<z<A$ are missing up to endpoints. For positive $z$ compare the point's projection with the top-right square vertex: $(1+\tan z)u+(1-\tan z)v>R(1+\tan z)$. For negative $z$ use the top-left vertex. Both left-hand sides are increasing in $u,v$ at fixed $|z|<\pi/4$.

For each trial slab weight $F$, two independent tests suffice. **First**, a missing interval of length $A+H$ gives $D\ge1-\cos((A+H)/2)$. The maximum over tangents of $F|\cos(\theta-\pi/4)|-\mu_jp$ is at most $\sqrt{(\mu_j+FR)^2+(FR)^2}-\mu_j$, by Cauchy–Schwarz. This test pays the charge if $d$ times that upper bound is at most $4RD$ using the stated lower estimate for $D$.

**Second**, orient the tangent as $(\cos\phi,\sin\phi)$ or $(\sin\phi,\cos\phi)$ for signed $|\phi|\le\pi/4$. Its projection speed along $u$ is $R(\cos\phi+\sin\phi)$ and $p=1-\cos\phi$. For the first orientation, lower-bound $|\sin(\phi+z)|$ with its signed integrand, using a negative sign below a switch $z_0\in[-H,A]$ and a positive sign above. For the second use $|\cos(\phi-z)|\ge\cos(\phi-z)$. Integration gives $D\ge a\cos\phi+b\sin\phi$ with the respective coefficients
$$
 (a,b)=\tfrac12(2\cos z_0-\cos A-\cos H,\ \sin A-\sin H-2\sin z_0)
 \quad\text{or}\quad
 (a,b)=\tfrac12(\sin A+\sin H,\ \cos H-\cos A).
$$
Set $X=dF/4-a$, $Y=dF/4-b$, $\gamma=B/(4R)$. If $(\gamma+X)^2+Y^2\le\gamma^2$ for both coefficient pairs, Cauchy–Schwarz gives $4RD+Bp\ge dFR(\cos\phi+\sin\phi)$ throughout. Either test pays the entire exterior charge. A point supplying no target has no charge.

## Exact arithmetic and the unrestricted conclusion

Split each band at multiples of $10^{-4}$. The [certificate](check_weighted_caps.py) uses rational half-angle tangents to construct $A,H,z_0$, tests weights on a $10^{-5}$ grid, and rechecks the chosen weight on every slab. For the first test a lower bound for $(A+H)/2$ follows from $\arctan t\ge t-t^3/3$ for $0\le t\le1$, and $1-\cos x\ge x^2/2-x^4/24$ there. The bounds on $R$ are verified by squaring. To round down the outer band's integral, the program drops offsets beyond its verified lower bound for $R$, equivalently assigning those offsets zero weight. The three certified integrated weights exceed $0.01328925$, $0.03084001$ and $0.06469548$, respectively, all larger than their prescribed $m_j$.

All exterior costs have now been paid. In particular,
$$
 b(Q)\ \ge\ 2+\frac{2\sum_j \lambda_jm_j^2}{4R+B}\ >\ 2.003012 .
$$
The segment calculation applies to finite or countable lists with finite summed length. For countable lists the finite crossing inputs pass by monotone convergence of the projected sums and union measures separately, and Tonelli's theorem applies to the exterior loss. The [rectifiable-to-straight approximation](square-lower-bound.md) transfers the uniform bound to all rectifiable barriers and their infimum. The new geometric argument and its use of the imported lemmas are a proof draft. The Python certificate checks the numerical inequalities with rational arithmetic.
