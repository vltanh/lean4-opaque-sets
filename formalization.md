# Lean formalization status

`OpaqueSets/Scalar.lean` contains uncompiled draft scalar lemmas only. No theorem about geometric barriers has been kernel-verified.

To formalize the main theorem faithfully, build the following dependencies:

1. Euclidean affine lines, all-line barrier predicate, measurable countably rectifiable sets and Hausdorff surface measure. Define the barrier infimum over this nonempty class (the boundary is a barrier).
2. Planar line-space parameterization and Crofton/Cauchy formulas. Prove the nonnegative incidence excess identity and affine Jacobian, and import or formalize the strict planar gap for nontriangles and equilateral triangles.
3. Hausdorff compactness of the normalized convex class and continuity of the barrier infimum. Quantitative appendix separately.
4. Rectifiable coarea for projection onto a plane complement, Haar Grassmannian averaging, and almost-everywhere rectifiable slices.
5. John ellipsoid, complementary-minor and Cauchy–Binet estimates, radial integrals and dimension-zero conventions.
6. Cone and graph-area estimate, plus matching John axes and relative-order statement.

The present Lean file deliberately does not postulate the missing geometric facts as axioms or present the conditional scalar statements as proofs of the original theorem. A complete Lean project with a pinned mathlib revision is deferred until those definitions and dependencies are in place.
