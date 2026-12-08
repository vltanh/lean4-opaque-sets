# The shape-dependent Jones gap for opaque barriers

For a compact convex body with interior in Euclidean space, a barrier meets every affine line meeting the body. How much must its measure exceed half the body's surface area? The manuscript proposes a positive lower bound in every dimension and constructs cones with a matching order of excess when the John ellipsoid's semiaxes are prescribed. The unrestricted theorem is a research proof draft. [Manuscript](paper/sharp-jones-gap.md) · [Literature](paper/literature.md)

## Lean proof coverage

The Palomar project compares eight declarations. Five cover the following individual steps.

| Declaration in `OpaqueSets.Palomar` | Mathematical statement |
|---|---|
| `affine_incidence_excess` | A planar stretch with principal factors $0<s\le S$ multiplies the integrated line-incidence excess by at least $s^2/S$. |
| `lateral_surface_blocks` | Every line meeting a solid cone meets its lateral surface, including lines in its base plane. |
| `optimal_axial_ellipsoid` | For a Euclidean base of dimension $k+1$, the specified inscribed axially symmetric ellipsoid attains the largest semiaxis product in that class. |
| `ellipsoid_section` | Every nonempty affine section of an ellipsoid is a translate of a scaled central section, including tangent sections. |
| `coordinate_minor_moment` | In an orthonormal random two-frame with equal mean squared coordinate minors, each has mean $1/\binom n2$. |

Three declarations give implications for the full geometric targets.

| Declaration in `OpaqueSets.Palomar` | Explicit geometric inputs |
|---|---|
| `conditional_fixed_body_gap` | A positive planar width bound, finite surface measure, and ordinary averaged coarea and section regularity give a uniform positive gap for every full-dimensional compact convex body. The proof covers every component count and uses no prescribed John axes. |
| `conditional_sharp_lower` | A planar width estimate with constant $10^{-700}$, finite surface measure, rectifiable section and coarea data, and bounds from the projected John ellipsoid. The conclusion bounds the infimum over every admissible barrier, including infinite-measure competitors. |
| `conditional_matching_cone` | For each axis list, the specified cone has those John axes, a rectifiable lateral surface, and the stated base and graph-area measurements. The conclusion gives the upper bound with a dimension-only coefficient. |

All eight are uncompiled Lean drafts. The geometric inputs listed above still require Lean proofs to establish the unrestricted theorem. [Statement surface](Challenge.lean) · [Solutions](Solution.lean) · [Fidelity and proof coverage](formalization.md)

The root project pins Lean and Mathlib and contains Palomar's Comparator configuration and formalization metadata. To check the draft on the pinned toolchain, run the following from the repository root.

```sh
lake build
lake comparator --config comparator.json
```

The source was checked for matching statement signatures, dependency pins and proof placeholders. Neither command above has been run for this draft. [Comparator](comparator.json) · [Metadata](formalization.yaml)
