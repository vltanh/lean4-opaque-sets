# A sharp shape-dependent Jones bound for opaque barriers, in Lean 4

[![Lean Action CI](https://github.com/vltanh/lean4-opaque-sets/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/vltanh/lean4-opaque-sets/actions/workflows/lean_action_ci.yml?query=branch%3Amain)

Draw a shape on a table and lay down some pieces of string. The pieces form an *opaque barrier* if every straight line that touches the shape also touches a piece of string. The goal is to use as little string as possible.

![A blue triangle with an orange barrier along its sloping sides. A horizontal line, a diagonal line, and a line along the base all meet the orange sides at marked points.](docs/figures/opaque-barrier.svg)

*The sloping sides alone form a barrier. Even a line along the base meets the barrier at the corners.*

For a convex shape such as a triangle or a disk, Jones's bound says a barrier needs at least half the perimeter in string. For a solid convex object, the corresponding bound is half its surface area. Markus Kiderlen asked whether every barrier for a fixed convex shape has to exceed that bound by some positive amount that depends only on the shape. [Kiderlen, §1, following (1.4)](https://arxiv.org/html/2605.13449v4#S1)

Yes. The proof gives a positive gap for each fixed shape and shows how it depends on the shape's dimensions. Flattening a triangle shows how small the gap can get as the shape changes.

![Two triangles with base length two. The orange barrier for the triangle of height one is 0.414 units longer than half its perimeter. At height one quarter the extra length is 0.031 units.](docs/figures/flattening-triangle.svg)

*Both triangles have the same base length. The extra length is the length of the orange sides minus half the triangle's perimeter.*

## The quantitative bound

Let $K\subset\mathbb R^n$, $n\ge 2$, be a compact convex body with interior, and let $a_1\ge\cdots\ge a_n>0$ be the semiaxes of the largest-volume ellipsoid contained in $K$. Every measurable, countably $(n-1)$-rectifiable opaque barrier has measure at least half the boundary measure of $K$ plus $c_nF(a)$. The coefficient $c_n>0$ depends only on dimension, and the shape factor is

$$F(a)=\left(\prod_{i=1}^{n-2}a_i\right)\frac{a_n^2}{a_{n-1}}.$$

For every prescribed list of positive ordered semiaxes, an affine cone attains the same order, with constants depending only on dimension. The infimum of the relative gap over that class has order $(a_n/a_{n-1})^2$. [Manuscript](docs/paper/main.pdf) · [LaTeX source and build instructions](docs/paper/README.md)

## Definitions

The target `K` is compact and convex, with nonempty interior. A barrier `B` may extend outside `K`, may be disconnected, and must meet tangent lines as well as lines through the interior.

```lean
def BlocksLines {V : Type*} [AddCommGroup V] [Module ℝ V] (K B : Set V) : Prop :=
  ∀ p ∈ K, ∀ v : V, v ≠ 0 → ∃ t : ℝ, p + t • v ∈ B
```

`barrierInf K` is the infimum of normalized Hausdorff measures over all measurable, countably rectifiable barriers. `JohnAxes K a` expresses maximal volume among all inscribed ellipsoids. [Definitions and statement correspondence](docs/definitions.md)

## Results

[Challenge](Palomar/Challenge.lean) states the targets in Mathlib's vocabulary. [Solution](Palomar/Solution.lean) gives the corresponding proof scripts. The principal statements are in the namespace `OpaqueSets.Palomar`.

| Declaration | Statement |
| --- | --- |
| `sharp_jones_lower` | The unrestricted infimum is at least half the boundary measure plus $c_nF(a)$, where $c_n=10^{-700}\kappa_{n-2}/(2n^2\binom n2)$. |
| `matching_cone` | Every positive ordered axis list is the John-axis list of an affine cone whose gap is at most $C_n F(a)$. |
| `fixed_body_gap` | Every compact convex body with interior in dimension at least two admits a positive gap uniform over its barriers. |
| `planar_width_bound` | A planar barrier has excess at least $10^{-700}w^2/(8D)$ for minimum width $w$ and diameter $D$. |
| `finite_rectangle_infimum` | Summed costs of finite rectangular barriers have the same infimum as the unrestricted Hausdorff measure. |
| `unit_equilateral_bound` | An opaque barrier for the unit equilateral triangle has length at least $1.500166$. |

## Proof outline

A finite family of support contacts in a normalized planar body yields either a nearby inscribed triangle or four separated neighborhoods. The triangle case transports an equilateral bound by an affine map. In the four-contact case, projected length spent outside the body or counted in overlapping projections forces a surplus. The line-space Jacobian carries the normalized estimate to an arbitrary body, with a factor determined by its minimum width and diameter.

In higher dimensions, thin prisms and compactness of the space of lines meeting the target reduce the barrier infimum to finite rectangular families. Haar averaging of flat-face slices and approximation from inside by polytopes apply the planar estimate to the ambient body. The two shortest John axes control the diameters of slices and the squared projection minor supplies the rotational average. The matching construction uses the lateral surface of a cone and the maximal-volume inscribed ellipsoid of its affine image.

| Stage | Lean |
| --- | --- |
| Affine transport and planar gap | [AffinePlanarGap](OpaqueSets/AffinePlanarGap.lean), [QuantitativeFour](OpaqueSets/QuantitativeFour.lean), [SharpJones](OpaqueSets/SharpJones.lean) |
| Finite rectangular competitors | [RectifiablePrisms](OpaqueSets/RectifiablePrisms.lean), [FiniteInfimum](OpaqueSets/FiniteInfimum.lean) |
| Haar slicing and passage to general bodies | [FiniteHaarLower](OpaqueSets/FiniteHaarLower.lean), [PolytopeLimit](OpaqueSets/PolytopeLimit.lean) |
| Prescribed-axis cones | [JohnCompletion](OpaqueSets/JohnCompletion.lean), [SharpUpper](OpaqueSets/SharpUpper.lean) |

## Prior work

Kawamura, Moriyama, Otachi, and Pach obtained a strict planar gap for nontriangles. Izumi improved Jones's bound for the equilateral triangle. Kiderlen and Pausinger gave explicit estimates for the unit square and disk. Kiderlen established higher-dimensional orientation stability. [References and related formalizations](docs/prior-work.md)

## Verification

Lean and Mathlib are pinned at `v4.36.0`. The proof library and Solution build and pass the axiom audit. Comparator checks the independent Challenge against the Solution. [Verification](docs/verification.md)

```sh
lake exe cache get
lake build
lake env lean scripts/Audit.lean
python3 scripts/sync_challenge_defs.py --check
lake env lake comparator --config=Palomar/comparator.json
```

[Comparator configuration](Palomar/comparator.json) · [Palomar metadata](Palomar/formalization.yaml)

## Layout

```text
OpaqueSets/     geometric proof modules and the imported equilateral proof
Palomar/        Challenge, Solution, Comparator configuration, and metadata
docs/           definitions, prior work, verification, and credits
docs/paper/     manuscript PDF and LaTeX source
scripts/        axiom audit
```

## Credits

The-Anh Vu-Le directs the work. The unit equilateral triangle estimate uses Toru Tanaka's Lean proof. [Credits](docs/CREDITS.md)

## License

[Apache-2.0](LICENSE). The adapted Tanaka modules retain their [MIT license](OpaqueSets/External/Tanaka/LICENSE).
