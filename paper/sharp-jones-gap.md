# A sharp shape-dependent Jones bound for opaque barriers

Research proof draft, 8 December 2026. Not independently refereed or kernel-verified. The [Lean coverage table](../formalization.md) identifies the geometric inputs that remain to be formalized.

## Statement

For a full-dimensional compact convex body K in R^n, n >= 2, a barrier B is a measurable countably (n-1)-rectifiable set meeting every affine line meeting K. It need not be connected or lie in K. Write S(K) = H^{n-1}(boundary K), b_n(K) = inf H^{n-1}(B), and Delta_n(K) = b_n(K) - S(K)/2. Throughout, Hausdorff measure has the Euclidean volume normalization: on each m-dimensional affine subspace it agrees with m-dimensional Lebesgue measure. Let a_1 >= ... >= a_n > 0 be the semiaxes of the John ellipsoid E of K and let kappa_m be the volume of the unit m-ball (kappa_0 = 1).

**Theorem.** Set
$$F(a)=\left(\prod_{i=1}^{n-2}a_i\right)\frac{a_n^2}{a_{n-1}}.$$
There are dimension-only constants c_n,C_n>0 for which
$$\Delta_n(K)\ge c_n F(a),\qquad c_n=\frac{10^{-700}\kappa_{n-2}}{2n^2\binom n2}.$$
For every prescribed positive ordered list a there exists a full-dimensional solid cone K with exactly those John semiaxes and Delta_n(K) <= C_n F(a). Consequently the infimum of the relative deficit over bodies with those semiaxes is comparable, with dimension-only factors, to (a_n/a_{n-1})^2. The power two is sharp in this uniform shape-class sense, not a claim about the optimal coefficient or the exact optimum for any specific body.

## 1. Affine transport of planar excess

Parameterize unoriented lines by unit normals u at angle theta modulo pi and signed offsets t. Write mu = dtheta dt. For a finite-length barrier B of K let e_B(l)=#(B intersect l)-1_{K intersect l nonempty}. It is nonnegative. Crofton and Cauchy formulas yield
$$\int e_B\,d\mu=2\mathcal H^1(B)-\operatorname{per}(K).$$
For an invertible planar A with smallest and largest singular values s,S, set q=|A^{-T}u|. The transformed line has normal A^{-T}u/q and offset t/q. The angular derivative has absolute value 1/(|det A| q^2); including the offset gives Jacobian 1/(|det A|q^3) >= s^2/S. Line counts and incidences are preserved. Applying the change of variables to the nonnegative excess and taking infima (A bijects the barrier classes) gives
$$\Delta_2(AK)\ge(s^2/S)\Delta_2(K).$$
Translations preserve the deficit. Every nondegenerate triangle is an affine image of an equilateral one; Izumi's bound [2] therefore handles all triangles. Together with [1] this proves the strict planar gap.

**Rectifiability convention.** Up to an H^1-null set N, a finite-length countably rectifiable set can be partitioned into measurable subsets of injective C^1 arcs [6]. Cover each subset in arclength parameters by closed intervals with arbitrarily small summable excess in length, and cover N by open disks with arbitrarily small total circumference. The resulting arcs and disk boundaries form a curve barrier, because any line through a point of a disk meets its circle. Its total curve length exceeds the original measure by arbitrarily little. The straight-barrier approximation [1, Lemma 4] then transfers all planar bounds to our convention. The reverse inequality between the two infima follows because curve barriers are countably rectifiable.

If a finite list of segments is required, [1, Lemma 4] gives finitely many replacements per curve and initially a countable list for a countable curve family. Here is the extra compactness step for our compact target. Close the resulting segments, and choose positive radii $r_i$ with $6\sum_i r_i<\epsilon$. In coordinates parallel and perpendicular to segment $i$, enlarge its bounding interval by $r_i$ at each end and thicken it by $r_i$ in both perpendicular directions. The two end edges of this rectangle and the axial segment joining their midpoints form a connected set of length equal to the old length plus $6r_i$. Its convex hull is the rectangle, so it meets every line meeting that rectangle. Treat a singleton using any choice of axis. Every line hitting the old segment meets the interior of the rectangle. Lines meeting each such interior form an open set in line space. The lines meeting compact $K$ form a compact set: their oriented representatives form a closed subset of the circle of unit normals times a bounded closed offset interval. A finite subcover therefore selects finitely many three-segment sets forming a barrier, with summed length at most the length of the countable list plus $\epsilon$. This justifies the finite reduction in Appendix A.

**Uniformity.** Let C_* be a positive lower bound of Delta_2(Q) over D subset Q subset 2D, with D the unit disk. It exists without the appendix: this normalized convex class is compact in Hausdorff distance; if the Hausdorff distance is eta<1, the support functions give (1-eta)Q subset Q' subset (1+eta)Q. For the barrier infimum, inclusion of bodies reverses inclusion of barrier classes; a positive dilation scales the infimum by its factor. Perimeter is monotone by the Cauchy width integral and has the same degree-one homogeneity. Thus each functional $f$ satisfies $(1-\eta)f(Q)\le f(Q')\le(1+\eta)f(Q)$ and is continuous on this class. The difference of barrier infimum and half-perimeter is continuous and attains a positive minimum by the preceding strict planar gap. Appendix A supplies the explicit C_*=10^{-700}.

For any planar L with width w (minimum over directions), diameter d, and John semiaxes u>=v, John inclusion gives v>=w/4 and u<=d/2. Affine transport from the normalized John position yields
$$\Delta_2(L)\ge C_*v^2/u\ge C_*w^2/(8d).$$

## 2. Slicing identity and lower bound

Let P be a random unoriented two-plane, Haar probability on G(n,2), and y in P^perp with Lebesgue measure. For any finite-measure countably (n-1)-rectifiable M, rectifiable coarea [7] yields
$$\mathbb E_P\int_{P^\perp}\mathcal H^1(M\cap(P+y))\,dy
=\lambda_n\mathcal H^{n-1}(M),\qquad
\lambda_n=\mathbb E_P|\operatorname{proj}_P\nu|\in(0,1],$$
where nu is any fixed unit vector. Indeed the tangential Jacobian of projection onto P^perp at a tangent hyperplane with normal nu_x is |proj_P nu_x|, whose Haar mean is constant. Slices are measurable and countably 1-rectifiable for almost every offset. For n=2 the offset space is a singleton of mass one and lambda_2=1.

On an interior section L=K intersect (P+y), its relative boundary is boundary K intersect (P+y), and the sliced barrier is a barrier for L. Tangent offsets form a null set in P^perp (for n=2 there are none). Outside the projection of K the slice excess is nonnegative. Thus subtraction of the two coarea identities gives, for every finite-measure barrier,
$$\lambda_n(\mathcal H^{n-1}(B)-S(K)/2)\ge
\mathbb E_P\int_{\operatorname{int}(\operatorname{proj}_{P^\perp}K)}\Delta_2(K\cap(P+y))\,dy.$$
Equivalently one may integrate the explicit measurable lower estimates below directly; no separate measurability assertion for the infimum over barriers is required. 

Center E at zero, let H be the span of its two shortest axes, and put j(P)=|det(proj_H restricted to P)|. For j>0, |proj_H v|>=j|v| for v in P because the larger projection singular value is at most one. Since E subset K subset nE, every section parallel to P has diameter at most 2n a_{n-1}/j. Put E'=proj_{P^perp} E and let t be the gauge of y in E'. For t<1 the section E intersect (P+y) is a translate of sqrt(1-t^2)(E intersect P). This follows by minimizing the quadratic form defining E on P+y; the minimizer is orthogonal to P for that form. The central section contains a disk of radius a_n; the width of the section of K is at least 2a_n sqrt(1-t^2). Finally,
$$\operatorname{vol}_{n-2}(E')\ge\kappa_{n-2}\left(\prod_{i=1}^{n-2}a_i\right)j(P),$$
by projecting E intersect H^perp and using equality of complementary orthogonal minors. These formulas also hold for n=2, with t=0, j=1 and kappa_0=1.

Apply the planar width/diameter bound, integrate over E', and use the radial integral of 1-t^2, which equals (2/n)vol(E'). We obtain
$$\lambda_n(\mathcal H^{n-1}(B)-S(K)/2)\ge
\frac{C_*\kappa_{n-2}}{2n^2}F(a)\,\mathbb E_P j(P)^2.$$
Cauchy-Binet says the sum of squares of all coordinate 2-minors of an orthonormal two-frame is one. Rotational symmetry gives E_P j(P)^2=1/binom(n,2). Set the pointwise estimate to zero when j=0. Since lambda_n<=1, this proves the asserted lower bound upon taking the infimum.

### A shorter proof for the qualitative fixed-body question

Any full-dimensional compact convex body admits radii $r,R>0$ and centers $c,o$ with $\overline B(c,r)\subseteq K\subseteq\overline B(o,R)$. The planar width estimate in Section 1 holds with some $C>0$ by compactness, independently of Appendix A. In the averaged coarea formula, take offsets relative to $c$. If the offset has norm at most $r/2$, the corresponding section contains a planar disk of radius $r/2$ around the projected center. Every point of that disk is within $r$ of $c$ by the triangle inequality. The section therefore has width at least $r$ and diameter at most $2R$. Its planar deficit is at least $Cr^2/(16R)$. Other regular nonempty sections have nonnegative deficit by Jones, and an empty section contributes nonnegative sliced barrier length. Integrating over the ball of offsets, then over plane directions, and using $0<\lambda_n\le1$ gives
$$
\Delta_n(K)\ \ge\ \operatorname{vol}_{n-2}\bigl(\overline B(0,r/2)\bigr)\,\frac{Cr^2}{16R}>0.
$$
In dimension two the offset ball has zero-dimensional volume one. This bound uses only the inner and outer radii of the fixed body. The preceding John-axis argument gives the sharper dependence on individual semiaxes for anisotropic bodies. The Lean draft proves the fixed-body implication under explicit planar and averaged coarea hypotheses. [Lean proof](../OpaqueSets/FixedBody.lean)

## 3. Matching cones

Let C={(x,z) in R^{n-1} x R : 0<=z<=1, |x|+z<=1}. Uniqueness and rotational/reflection symmetry of the John ellipsoid give radial semiaxis r, vertical semiaxis h, center (0,d). The ellipsoid is contained in C iff d>=h and d+sqrt(r^2+h^2)<=1, by testing supporting half-spaces. For maximum volume d=h and r^2=1-2h, so maximize h(1-2h)^{(n-1)/2}. Its unique maximum occurs at h=1/(n+1), r=sqrt((n-1)/(n+1)).

Stretch coordinate i<n by L_i=a_i/r and the last coordinate by H_0=a_n/h. Affine equivariance of the John ellipsoid gives exactly the prescribed axes. The lateral surface is the graph z=f(x)=H_0(1-|diag(L_i^{-1})x|) over the ellipsoidal base D_0. It is a barrier: a line in the base hyperplane meeting the base meets its rim; a transverse line meeting the cone has a chord with at least one lateral endpoint (including tangencies); a parallel line off the base meets only lateral boundary at chord endpoints. Thus the barrier works for all lines, not just almost all.

The Lipschitz graph has |grad f|<=H_0/L_{n-1} almost everywhere. The graph and base meet only at their common rim, which has zero $(n-1)$-dimensional measure. Hence half the difference between the graph area and the base area is the excess of this particular barrier above $S(K)/2$. It gives an upper bound on the infimal deficit. Using sqrt(1+v)-1<=v/2 for v>=0 gives
$$\Delta_n(K)\le \frac{\operatorname{vol}_{n-1}(D_0)H_0^2}{4L_{n-1}^2}
=\frac{\kappa_{n-1}r^{3-n}}{4h^2}F(a).$$
The concentric axis boxes with half-lengths $a_i/\sqrt n$ and $n a_i$ satisfy lower box $\subset E\subset K\subset nE\subset$ upper box. Surface area of convex bodies is monotone by Cauchy's projection formula. For a box with half-lengths $s a_i$, its surface area is $2^n s^{n-1}\sum_i\prod_{k\ne i}a_k$. The sum lies between $\prod_{i<n}a_i$ and $n\prod_{i<n}a_i$ by the ordering of the axes. Thus $S(K)$ is comparable to $\prod_{i<n}a_i$ with dimension-only constants. Dividing proves the claimed relative order for prescribed semiaxes, including optimality of the quadratic exponent.

## 4. Ellipsoids and balls with better explicit constants

Write eps=1.076*10^{-6}, the published planar unit disk gap [4, Theorem 1.2]. If v_P<=u_P are the semiaxes of E intersect P, homothetic sections and affine transport give slice gap at least eps (v_P^2/u_P)sqrt(1-t^2). Here v_P>=a_n, u_P<=a_{n-1}/j(P). The mean of sqrt(1-t^2) over E' is Gamma(3/2)Gamma(n/2)/Gamma((n+1)/2). This equals lambda_n: for n>2 the squared length of projection of a fixed unit vector to a random 2-plane has beta distribution with parameters 1,(n-2)/2. For n=2 both factors are one. Canceling these factors in coarea gives
$$\Delta_n(E)\ge \frac{\varepsilon\kappa_{n-2}}{\binom n2}F(a).$$
For the radius-R ball, all central two-sections have semiaxes R and the projection has volume kappa_{n-2} R^{n-2}. Keeping these exact quantities gives Delta_n(R D_n)>=eps kappa_{n-2}R^{n-1}. For a solid unit ball in R^3 the barrier area is at least 2*pi+2.152*10^{-6}.

## Appendix A. An explicit normalized planar gap

We give a deliberately conservative proof that D subset K subset 2D implies Delta_2(K)>=10^{-700}. Use [1, Lemmas 5,6,7'] or [4, Lemmas 2.1,2.2 and Corollary 2.5] and [2]. By the rectifiable-to-straight reduction it suffices to work with finite straight barriers (remove overlaps of positive length). Set t=10^{-20}, tau=t^2, rho=t^3, beta=t^{10}, zeta=t^{12}.

**Localized support points.** Partition the normal circle into equal macroarcs of length in [tau/2,tau]. Split each into M=ceil(100/rho) equal subarcs. Support points can be chosen in cyclic boundary order, with a consistent convention at flat faces; their successive boundary arc lengths within a macroarc sum to at most per(K)<=4*pi. Thus some subarc has boundary arc length <=4*pi/M<rho/7. Its middle normal u has a support contact x on that arc, and its endpoint normals are u cos(alpha) +/- v sin(alpha) with alpha>=tau rho/500 and contacts x_+,x_- at distance <rho/7 from x. For y in K put d=h_K(u)-u dot y. The support inequality at x_+ gives v dot(y-x)<=rho/7+d cot(alpha), and the other endpoint bounds its negative. For d<=2beta this yields |y-x|<=2beta+rho/7+2beta/alpha<rho. Keep one such contact per macroarc; let Q be their convex hull. Any unit normal u' is within 2tau of a selected normal u. Comparing support points and using diam(K)<=4 gives 0<=h_K(u')-h_Q(u')<=8tau. In particular Q subset K subset Q+8tau D and 0.99D subset Q.

**Triangle alternative.** Let T be a maximum-area triangle of selected contacts. It is maximum-area among triangles in Q by separate convexity of the absolute determinant in each vertex. Its area is >=1, since Q contains 0.99D. An affine map from the unit-side equilateral triangle to T has |det A|>2 and largest singular value <=8: the edge matrix of T has Frobenius norm <=4sqrt(2) and the equilateral edge matrix has smallest singular value 1/sqrt(2). Thus its smaller singular value >=1/4. Affine transport and Izumi give Delta_2(T)>=((1/4)^2/8)5*10^{-13}>10^{-15}. If every selected contact lies in T+tD, then T subset K subset T+(t+8tau)D. Barrier monotonicity, perimeter monotonicity and the parallel body perimeter formula give Delta_2(K)>=Delta_2(T)-pi(t+8tau)>10^{-700}.

**Four separated neighborhoods.** Otherwise choose a contact z at distance >t from T. By maximality each barycentric coordinate of z relative to T has absolute value <=1. Exactly one coordinate is negative, say -nu; the others sum to 1+nu and are each >=nu. Writing z=(1+nu)y-nu x, with y on the opposite edge and x the remaining vertex, gives nu>t/4 by the diameter bound. The four contacts x_i consisting of the three vertices and z therefore have every triple of area >=t/4. Pair distances are >=t/8, and the sine between any two lines from one contact to the others is >=t/32 by the area formula. The unoriented directions at each contact are separated by more than 2lambda for lambda=t/100. Put R_i=x_i+2rho D.

**Forcing length near the contacts.** Let K_zeta be the set of points from which K cannot be contained in the interior of a wedge of opening pi-zeta. It contains K and lies in K+4tan(zeta/2)D subset K+4zeta D. Indeed, from p outside K at distance d, along the axis from p to its nearest point of K all points of K have depth >=d and transverse displacement <=4; their wedge angle is <=2 arctan(4/d). In the strip h_K(u_i)-beta<=u_i dot p<=h_K(u_i), every point p in K_zeta belongs to R_i: take a q in K at distance <=4zeta and apply the localized support estimate to q, whose support depth is <=beta+4zeta<2beta. Each test line in this strip meets K (minimum width >=2). Projection lengths therefore imply either the barrier outside K_zeta has length >=beta/2 or each R_i contains barrier length >=beta/2. In the first case the outside-waste inequality gives deficit >=(beta/2)(1-cos(zeta/2))>=beta zeta^2/32=t^{34}/32>t^{35}. For straight barriers one may decompose and exhaust open portions of segments from within, or apply [4, Lemmas 2.1 and 2.2] directly.

**Facing pair.** In the other case put eta=beta/8 and gamma=lambda/2. Call an ordered incidence (i,j) bad when the barrier in R_i making angle at least lambda with x_i x_j has length <=eta. Two bad incidences at a single i are impossible: the complementary narrow cones are disjoint, and the length in R_i is >=beta/2>2eta. At most four of the six unordered pairs can have a bad incidence. Choose a pair with neither incidence bad and rotate its centers to the horizontal. Both disks have barrier portions of length >eta composed of segments making angle >=lambda with the horizontal. Normal gaps between disks for strips of inclinations +/- (lambda-gamma) are at least
(t/8) sin(t/200)-4rho >=t^2/4000>eta sin(gamma).
The disks lie in a disk of diameter 5 about the midpoint. The hypotheses of [4, Corollary 2.5] are satisfied, so, conservatively using radius bound D=5, the deficit is >=(eta sin gamma)^2/10 >=t^{22}/(10*3200^2)>t^{35}. The infimum over barriers gives t^{35}=10^{-700}, as claimed.

## References and novelty

1. A. Kawamura, S. Moriyama, Y. Otachi, J. Pach, *A lower bound on opaque sets*, SoCG 2016, 46; Comput. Geom. 80 (2019), 13–22. https://doi.org/10.4230/LIPIcs.SoCG.2016.46
2. T. Izumi, *Improving lower bound on opaque set for equilateral triangle*, Discrete Appl. Math. 213 (2016), 130–138. https://arxiv.org/abs/1509.03846
3. M. Kiderlen, *Stability for barriers of n-dimensional convex bodies with surface area close to Jones' bound*, arXiv:2605.13449v4 (28 September 2026), Introduction, explicitly identifies the fixed-body gap as open. https://arxiv.org/html/2605.13449v4
4. M. Kiderlen and F. Pausinger, *Explicit lower bounds for opaque sets of unit square and unit disc*, Acta Math. Hungar. 178 (2026), 289–303. https://doi.org/10.1007/s10474-026-01606-x
5. S. Steinerberger, *A stability version of the Jones opaque set inequality*, https://arxiv.org/abs/2501.01004 (2025). Its angular stability also suggests qualitative affine transport; the explicit Crofton density comparison above provides a direct route.
6. P. Mattila, *Rectifiability: a survey*, https://arxiv.org/abs/2112.00540, Section 4.1.
7. L. Ambrosio, N. Fusco and D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford, 2000, Theorem 2.93.
8. R. Howard, *The John ellipsoid theorem*, Theorem 1; also standard John inclusion and uniqueness.
9. T. Tanaka, *Planar Opaque Set Lower Bounds for Unit Square, Unit Disk, and Equilateral Triangle*, Palomar record dated 5 December 2026, https://delphi.science/r/palomar/PALOMAR-2026-12-05-000065 . Reports substantially stronger explicit bounds for three particular planar shapes; not used here and not independently audited. See literature.md.

The central contribution is the affine transport and all-dimensional slicing/John-axis result, not a new numerical record in the unit square or unit disk. The compactness proof establishes the main sharp-order statement independently of the quantitative appendix. The exact shortest barrier and existence of a minimizing barrier in the unrestricted class remain open.
