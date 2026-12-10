# Definitions and statement correspondence

`Space d` is `EuclideanSpace ℝ (Fin d)` with its Euclidean norm. `hmeasure k` is Euclidean-normalized $k$-dimensional Hausdorff measure. In dimension two, `hmeasure 1 (frontier K)` is the perimeter of a full compact convex body. The ambient results use dimension `m + 2`, so `unitVolume m` is the volume of a unit ball in the space of offsets of a two-plane. The empty factor in `longProduct` is one in the planar case. [Shared definitions](../OpaqueSets/Defs.lean)

`Rectifiable k B` allows every Hausdorff-measurable set covered, up to a Hausdorff-null remainder, by countably many Lipschitz images of subsets of $\mathbb R^k$. `BlocksLines K B` tests every line through every point of `K`. The full set `B`, including its null remainder, can witness this property. `barrierInf` takes the infimum in the extended nonnegative reals, so the definition accommodates competitors of infinite measure. The independent Challenge includes the shared definition block and imports only Mathlib. [Challenge](../Palomar/Challenge.lean)

`JohnAxes K a` uses a translated, orthogonally oriented ellipsoid with positive, decreasing semiaxes. Its volume must dominate the volume of every inscribed translated invertible linear image of the unit ball. `shape a` is $F(a)$ in the manuscript. The lower and upper statements add a real nonnegative term, converted with `ENNReal.ofReal`, to half the boundary measure.

| Manuscript topic | Lean declaration in `OpaqueSets.Palomar` |
| --- | --- |
| Additive lower bound and matching sharp order | `sharp_jones_lower`, `matching_jones_bounds` |
| Prescribed semiaxes and the cone construction | `matching_cone`, `lateral_surface_blocks`, `optimal_axial_ellipsoid` |
| Planar bound and its normalized form | `planar_width_bound`, `normalized_planar_gap` |
| Affine incidence transport | `affine_incidence_excess` |
| Flat competitor approximation | `finite_rectangular_approximation`, `finite_rectangle_infimum`, `finite_line_cover` |
| Ellipsoid sections and the rotational minor average | `ellipsoid_section`, `coordinate_minor_moment` |
| Strict gaps | `fixed_body_gap`, `planar_gap` |

`SliceData` and `FixedBodyCoarea` require finite barrier-section length for almost every direction and almost every offset, including planes that miss the target. On those planes the target section has zero perimeter, so the coarea integrand equals the barrier-section length. [Shared definitions](../OpaqueSets/Defs.lean)

The quantitative Lean route uses flat-face coarea and inner polytopes. The manuscript presents rectifiable coarea directly and derives the finite-face route in its appendix. Its equilateral input is Izumi's published bound, which suffices for the displayed universal constant. The Lean route uses Tanaka's stronger $1.500166$ estimate. The ball and ellipsoid refinements use a disk-specific constant. [Manuscript](paper/main.pdf) · [Supplement](paper/ellipsoids.md)
