# An unrestricted lower bound of 2.002207 for the unit square

**Theorem (proof draft).** Write $Q=[-1/2,1/2]^2$. Every measurable countably 1-rectifiable set that meets every line meeting $Q$ has length at least $2.002207$. The result allows disconnected barriers and barriers extending outside the square.

Tanaka's December 2026 proof gives $2.001472$. Its crossing argument uses two pairs of opposite corners. We keep track of the diagonal projection actually supplied by each exterior piece in each corner interval. A piece that can supply two intervals lies farther from the square and incurs a larger loss in the Crofton integral. This pays for its contribution to both intervals.

## Inputs and constants

Use diagonal coordinates $u=(x+y)/\sqrt2$, $v=(-x+y)/\sqrt2$, and put $R=1/\sqrt2$. Unoriented normal angles range over $[0,\pi)$. For a segment with direction $\theta$ let $p(\theta)=1-\cos\phi$, where $\phi\in[0,\pi/4]$ is its angular distance from the nearest coordinate axis. All decimals below are exact rationals.

$$
t=.55639,\quad v_0=.214060,\quad k=.42043,\quad z=.23222,\quad
\mu=12.72,\quad c=.42023,\quad m=.063335.
$$

We use the following lemmas in Toru Tanaka's [source at the registered revision](https://github.com/truth-mines/planar-opaque-set-bounds/tree/e8b63244eae652bdfc34d297c5c00a1f73c2118e). Their hypotheses used here are as follows.

1. **Viewing angle.** For $0<q<\pi/4$, let $H_q$ be the intersection of the four disks of radius $1/(2\sin q)$ with centers $(0,\pm(1-\cot q)/2)$ and $(\pm(1-\cot q)/2,0)$. Every point outside $H_q$ has a missing interval of normal angles of length $q$, meaning its projection lies outside the corresponding projection of the square throughout that interval. For points of $H_q$, the norm is at most $R$ and
   $$
   u^2+v^2+(\cot q-1)R(|u|+|v|)\le\cot(q)/2 .
   $$
   [Viewing-angle lemma](https://github.com/truth-mines/planar-opaque-set-bounds/blob/e8b63244eae652bdfc34d297c5c00a1f73c2118e/PlanarOpaqueSets/UnitSquare.lean#L651), [diagonal estimate](https://github.com/truth-mines/planar-opaque-set-bounds/blob/e8b63244eae652bdfc34d297c5c00a1f73c2118e/PlanarOpaqueSets/UnitSquare.lean#L863), [norm estimate](https://github.com/truth-mines/planar-opaque-set-bounds/blob/e8b63244eae652bdfc34d297c5c00a1f73c2118e/PlanarOpaqueSets/UnitSquare.lean#L940).
2. **Crossing.** In the two regions $u\ge t, |v|\le v_0$ and $u\le-t, |v|\le v_0$, suppose every piece lies in the radius-$R$ disk. Write $a=\pi/4$ for the $u$-axis angle and $d_\pi$ for acute unoriented angular distance. Give a segment of length $s$ weight $s\max(0,\sin(d_\pi(\theta,a)-k))$. Let $W_+, W_-$ be the two sums of weights. For $0\le k<\pi/4$ and $g=2(t\sin k-v_0\cos k)\ge0$, the integral of the sum of projected lengths minus the length of the union of those projections, over $[3\pi/4-k,3\pi/4+k]$, is at least $\min(g,W_+)\min(g,W_-)/(2R)$. Interchange $u,v$ for the other pair, whose normal-angle interval is centered at $\pi/4$. These intervals are disjoint. This is Tanaka's asymmetric crossing lemma specialized to the two rectangular regions. The endpoint separations are $g$ and the distance between points from opposite regions is at most $2R$. [First pair](https://github.com/truth-mines/planar-opaque-set-bounds/blob/e8b63244eae652bdfc34d297c5c00a1f73c2118e/PlanarOpaqueSets/UnitSquare.lean#L1193), [second pair](https://github.com/truth-mines/planar-opaque-set-bounds/blob/e8b63244eae652bdfc34d297c5c00a1f73c2118e/PlanarOpaqueSets/UnitSquare.lean#L1235).
3. **Orientation.** For $a=\pi/4,3\pi/4$,
   $$
   c|\cos(\theta-a)|\le \max(0,\sin(d_\pi(\theta,a)-k))+\mu p(\theta).
   $$
   To apply the [orientation lemma](https://github.com/truth-mines/planar-opaque-set-bounds/blob/e8b63244eae652bdfc34d297c5c00a1f73c2118e/PlanarOpaqueSets/UnitSquare.lean#L398), put $d=\pi/4-k$. Its scalar hypotheses are $0\le k\le\pi/4$, $\mu,c\ge0$,
   $(\mu+cR-\sin d)^2+(cR+\cos d)^2\le\mu^2$, $c\cos k\le\mu(1-\cos d)$, and $c\sin k\le\mu\sin d$. The certificate checks each.

Here and below, the countable-segment version of the crossing lemma follows by applying the finite version to the first $N$ pieces in each group. The projected sums, union measures and capped weights converge monotonically, and the integral of the total projected length is finite. The inequality passes to the limit before subtracting. By [Kawamura–Moriyama–Otachi–Pach, Lemma 4](https://doi.org/10.4230/LIPIcs.SoCG.2016.46), it suffices to prove the bound for countable straight barriers of finite total length. For the Hausdorff-length convention, cover a countably rectifiable barrier up to a null set by measurable disjoint portions of injective rectifiable arcs. Cover their arclength parameters with intervals of arbitrarily small total extra length and include their arc images. Cover the null set by open disks of arbitrarily small total circumference and include their boundary circles. A line through any covered null point hits its disk boundary. This yields curve barriers with parametrized total length tending from above to the original Hausdorff length. Apply the straight-barrier reduction to these.

## Projection accounting

Let $L$ be total segment length and set $\delta=L-2$. The two full diagonal shadows of the square each have length $2R$. The two absolute direction cosines at a segment angle sum to $\sqrt2\cos\phi$. Thus the total orientation penalty obeys
$$
\sum_s |s|p(\theta_s)\le L-2=\delta .
$$

Split all segments at the disk boundaries of $H_z$ and at the diagonal levels $\pm t,\pm R$ in both coordinates. The four target intervals are $[t,R]$ and $[-R,-t]$ in each coordinate. A piece is active for an interval if its projection supplies positive length in the interval. Endpoints have zero projection length. Segments contained in partition lines can be assigned to either neighboring class consistent with their coordinates; their projection normal to that line has zero length.

Within $H_z$, assign to group $i$ all pieces lying in its signed cap $u\ge t, u\le-t, v\ge t$, or $v\le-t$. These four groups are disjoint up to endpoints. Indeed the diagonal estimate implies $|u|\ge t\Rightarrow |v|\le v_0<t$ and conversely. This uses monotonicity in both magnitudes and
$$
 t^2+v_0^2+(\cot z-1)R(t+v_0)>\cot(z)/2.
$$
The other interior pieces are retained when computing total opacity. Write $P_i$ for the orientation penalty of group $i$ and $P_{\rm ext}$ for the penalty of all pieces outside $H_z$.

For each target interval $i$, let $e_i$ be the sum of the lengths of exterior projections within that interval, counting contributions with multiplicity. Since every offset line meeting $Q$ is blocked, the projection supplied by the corresponding interior group, counted with multiplicity, is at least $R-t-e_i$. The orientation inequality yields
$$
  W_i\ge c(R-t)-ce_i-\mu P_i.
$$
Both $c(R-t)$ and $g=2(t\sin k-v_0\cos k)$ are at least $m$. Consequently $V_i=\min(g,W_i)\ge (m-ce_i-\mu P_i)_+$.

For each exterior piece $s$, choose $q_s=.7$ if it is active for two target intervals, and $q_s=z$ otherwise. At most one interval per coordinate can receive positive length from a single piece after splitting. When both coordinates are active, all interior points of the piece have $u^2+v^2\ge2t^2>1/2$. They are outside $H_{.7}$ by its norm bound. All other exterior pieces already lie outside $H_z$. Thus the viewing-angle lemma supplies a missing normal interval of length $q_s$ at almost every point of the piece.

For a straight piece $s$, integrate its projected length falling inside the square's shadow over normal directions $\alpha\in[0,\pi)$. The integrand can be obtained by integrating $|\cos(\alpha-\theta_s)|$ in arclength along the part projecting inside that shadow. Over any missing interval of length $q_s$, the integral of the absolute cosine is at least $2(1-\cos(q_s/2))$, its value for an interval centered on a zero. Fubini therefore bounds the integrated covered length by $2|s|\cos(q_s/2)$.

At each angle, the square's shadow length is at most the length of the union of all interior projections plus the sum of the exterior projections clipped to the square's shadow. The union of the interior projections is at most their summed length minus the overlap within any chosen pair of interior groups. This inequality permits counting an interior overlap even if part of it falls outside the square's shadow. The square's integrated shadow length is 4, while all projected segment lengths counted with multiplicity integrate to $2L$. Subtract the exterior loss and apply the two interior crossing losses on their disjoint normal intervals to obtain
$$
 \delta\ge \sum_{s\ \mathrm{exterior}} |s|(1-\cos(q_s/2))
       + \frac{V_1V_2+V_3V_4}{4R},
$$
numbering the two opposite pairs as $(1,2),(3,4)$. For $x,y\ge0$, $(m-x)_+(m-y)_+\ge m^2-m(x+y)$. Since $\sum P_i\le\delta-P_{\rm ext}$, it follows that
$$
 (4R+m\mu)\delta\ge 2m^2+
 4R\sum_{s\ \mathrm{exterior}} |s|(1-\cos(q_s/2))
 -m\left(c\sum_i e_i-\mu P_{\rm ext}\right).
$$

## Paying for each exterior projection

An exterior piece serving zero or one interval contributes at most $|s|\cos(\pi/4-\phi)$ to $\sum_i e_i$. By Cauchy–Schwarz,
$$
 c\cos(\pi/4-\phi)-\mu(1-\cos\phi)
 \le \sqrt{(\mu+cR)^2+(cR)^2}-\mu \le .3006 .
$$
The certificate checks $m(.3006)\le4R(1-\cos(z/2))$. An exterior piece serving both directions contributes at most $\sqrt2 |s|$ to $\sum_i e_i$, and $m c\sqrt2\le4R(1-\cos(.7/2))$. Here we may discard its nonnegative orientation penalty. These per-piece inequalities make the last two terms of the preceding lower bound jointly nonnegative. Therefore
$$
 \delta\ge \frac{2m^2}{4R+m\mu}>\frac{2207}{10^6}.
$$
The strict scalar inequality leaves a margin independent of the barrier, so the stated weak bound passes to the rectifiable barrier infimum.

## Verification and scope

Run `python3 check_square_bound.py` in this directory. The script uses rational arithmetic, encloses sine and cosine by consecutive alternating Taylor sums, bounds $R$ by squaring rationals, and checks every numerical hypothesis including the final strict inequality. The script verifies only scalar inequalities. The geometric argument uses the three pinned inputs above. This proof has not been independently refereed or formalized end to end. The classical candidate has length $\sqrt2+\sqrt6/2$.
