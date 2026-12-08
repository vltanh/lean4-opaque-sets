# The shape-dependent Jones gap for opaque barriers

How far above half the surface area must a barrier lie if it meets every line through a given convex body? The manuscript proposes a lower bound in every dimension. For a body with ordered John semiaxes $a_1\ge\cdots\ge a_n>0$, the proposed additive scale is
$$F(a)=\left(\prod_{i=1}^{n-2}a_i\right)\frac{a_n^2}{a_{n-1}}.$$

The Lean source now gives an explicit cone for **every prescribed axis list**, proves its ellipsoid has maximal volume among all inscribed ellipsoids, and bounds the cone's barrier infimum by half its surface area plus $C_n F(a)$. The manuscript reduces the unrestricted lower bound to planar estimates and finite flat faces. The Lean lower bound remains conditional. The manuscript and Lean files are research drafts. [Manuscript](paper/sharp-jones-gap.md) · [Finite-face reduction](paper/polyhedral-reduction.md) · [Literature](paper/literature.md) · [Proof coverage](formalization.md)

## Compared declarations

| Declaration in `OpaqueSets.Palomar` | Statement |
|---|---|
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

The independent statement file imports Mathlib. Its ten deliberate holes define the comparison targets. The solution and its local imports contain proof scripts for all ten declarations. Static checks covered signatures, shared definitions, dependency pins and metadata. Lean and Palomar Comparator have not been run. [Challenge](Challenge.lean) · [Solution](Solution.lean) · [Comparator](comparator.json) · [Metadata](formalization.yaml)
