# The shape-dependent Jones gap for opaque barriers

How far above half the surface area must a barrier lie if it meets every line through a given convex body? The manuscript proposes a lower bound in every dimension. For a body with ordered John semiaxes $a_1\ge\cdots\ge a_n>0$, the proposed additive scale is
$$F(a)=\left(\prod_{i=1}^{n-2}a_i\right)\frac{a_n^2}{a_{n-1}}.$$

The Lean draft gives the unrestricted lower bound and a cone with matching axis dependence for every prescribed list of positive semiaxes. Its planar estimate is $10^{-700}w^2/(8D)$ for width $w$ and diameter $D$. The constant is uniform and deliberately small. The scripts have not been compiled or kernel-checked. [Main declarations](OpaqueSets/SharpJones.lean) · [Statement fidelity](formalization.md) · [Manuscript](paper/sharp-jones-gap.md)

| Declaration in `OpaqueSets.Palomar` | Statement |
|---|---|
| `matching_jones_bounds` | The unrestricted lower estimate and prescribed-axis upper construction have the same dependence on the semiaxes. |
| `sharp_jones_lower` | A dimension-dependent positive multiple of $F(a)$ bounds the additive excess from below. |
| `normalized_planar_gap` | The gap is at least $10^{-700}$ for every planar convex body between the concentric disks of radii one and two. |
| `planar_width_bound` | The unrestricted planar excess is at least $10^{-700}w^2/(8D)$. |
| `finite_rectangular_approximation` | Any strictly larger cost ceiling permits a finite family of rectangular faces that meets every target line. |
| `finite_rectangle_infimum` | The infimum of summed rectangular costs equals the unrestricted infimum. |
| `unit_equilateral_bound` | The unrestricted infimum for the unit equilateral triangle is at least $1.500166$, using Toru Tanaka’s estimate. |
| `sharp_lower_from_planar_width` | The planar width inequality implies the general John-axis lower bound. |
| `fixed_body_gap` | Every fixed compact convex body with interior has an unrestricted positive additive Jones gap in dimension at least two. The constant may depend on the body. |
| `planar_gap` | Every full-dimensional compact convex planar body has positive unrestricted half-perimeter excess. |
| `matching_cone` | For every dimension $n\ge2$ and every positive ordered axis list, an affine cone has those John axes and the required upper bound. |
| `conditional_sharp_lower` | A quantitative planar width estimate and the listed slicing data give the stated lower bound for every body and barrier. |
| `conditional_fixed_body_gap` | Strict planar gaps for each full body and averaged rectifiable slicing give one positive gap for all barriers of a fixed body. |
| `finite_line_cover` | A finite selection of local barriers still meets every target line when open regions cover an existing barrier of a compact target. |
| `convex_boundary` | Every nonempty compact convex set in dimension $n\ge2$ has rectifiable boundary of finite surface measure. |
| `affine_incidence_excess` | A planar stretch with principal factors $0<s\le S$ transports integrated incidence excess with factor at least $s^2/S$. |
| `lateral_surface_blocks` | The lateral surface of a solid cone meets every line meeting the cone, including lines in the base plane. |
| `optimal_axial_ellipsoid` | The specified axial ellipsoid in the unit cone maximizes the semiaxis product in the axial class. |
| `ellipsoid_section` | Each nonempty affine section of an ellipsoid is a translate of a scaled central section, including tangencies. |
| `coordinate_minor_moment` | An orthogonally invariant probability law on orthonormal two-frames exists, and each squared coordinate minor has mean $1/\binom n2$. |

The independent statement file imports Mathlib. Its deliberate holes define the comparison targets. The solution and its local imports contain proof scripts for all compared declarations. Static checks covered signatures, shared definitions, dependency pins and metadata. Lean and Palomar Comparator have not been run. [Challenge](Challenge.lean) · [Solution](Solution.lean) · [Comparator](comparator.json) · [Metadata](formalization.yaml)
