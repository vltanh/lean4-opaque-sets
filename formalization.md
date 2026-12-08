# Formalization and statement fidelity

The opaque barrier infimum ranges over Hausdorff-measurable, countably rectifiable sets meeting every affine line meeting a compact convex body. Competitors may have infinitely many components, extend outside the body, or have infinite measure. The objective takes values in the extended nonnegative reals. The John ellipsoid is an inscribed Euclidean ellipsoid whose volume dominates that of every inscribed translated invertible linear image of the unit ball. [Definitions](OpaqueSets/Geometry.lean)

## Cone upper bound

The proof of `matching_cone` uses only the dimension and the prescribed positive ordered semiaxes. Horizontal sections bound the volume of an arbitrary tilted or translated ellipsoid by the volume of a fitting axial ellipsoid. A one-variable optimization determines its radii. A diagonal affine stretch prescribes all axes. [Maximal-volume proof](OpaqueSets/JohnCompletion.lean) · [Axial optimization](OpaqueSets/ConeVolume.lean)

The cone roof is a barrier for every affine line hitting the body. A Lipschitz parametrization proves its rectifiability and bounds its area. The roof and open base are disjoint subsets of the frontier. Their areas bound the infimal excess by an explicit dimension-only multiple of the required axis expression. This proof gives a larger dimension-only coefficient than the graph-area calculation in the manuscript. Both yield the stated exponent. [Cone opacity](OpaqueSets/Cone.lean) · [Graph](OpaqueSets/ConeGraph.lean) · [Excess](OpaqueSets/ConeExcess.lean) · [Coefficient](OpaqueSets/PrescribedCone.lean) · [Combined theorem](OpaqueSets/SharpUpper.lean)

## Qualitative Jones gap

`fixed_body_gap` states that each compact convex body with interior admits a positive gap uniform over all its rectifiable barriers. The planar proof uses a four-contact projection estimate for nontriangles and affinely transports the equilateral bound for triangles. Compactness makes the planar gap uniform on sections between concentric disks. Finite coarea and inner approximation then give the result in all dimensions. [Planar and ambient theorems](OpaqueSets/JonesStrict.lean) · [Four contacts](OpaqueSets/PlanarNontriangle.lean) · [Cauchy estimate](OpaqueSets/PlanarCauchy.lean) · [All triangles](OpaqueSets/AllTriangles.lean) · [Ambient estimate](OpaqueSets/FiniteBodyGap.lean)

## Quantitative lower bound and finite approximation

`sharp_jones_lower` and `matching_jones_bounds` are the unconditional quantitative statements. For a normalized body, a finite family of support contacts gives either a nearby inscribed triangle or four separated shallow caps. Affine transport of Tanaka’s equilateral estimate controls the first case. The projection lost at four contacts controls the second case. A maximal-area inscribed ellipse normalizes an arbitrary body, and affine transport of the unrestricted excess gives the width estimate. [Main theorem](OpaqueSets/SharpJones.lean) · [Dichotomy](OpaqueSets/QuantitativeFour.lean) · [Triangle branch](OpaqueSets/NearTriangle.lean) · [Four-contact branch](OpaqueSets/PlanarExplicitFour.lean) · [Affine transport](OpaqueSets/AffinePlanarGap.lean) · [Normalization](OpaqueSets/PlanarAffineNormalization.lean)

`finite_rectangle_infimum` compares the summed area of finite families of rectangular faces to the full barrier infimum in dimensions at least two. The argument covers singular chart images and the entire Hausdorff-null remainder, then uses a finite subcover in the space of lines. The cost approximation allows an arbitrarily large number of faces. [Competitor approximation](OpaqueSets/RectifiablePrisms.lean) · [Infimum equality](OpaqueSets/FiniteInfimum.lean)

`sharp_lower_from_planar_width` isolates the planar input, `PlanarWidthEstimate (1 / 10^700)`. The source derives the enclosing John ellipsoid bound from volume maximality, integrates slices of finite flat competitors and polytope boundaries in the same Haar-distributed frames, and passes to inner polytopes. [John enclosure](OpaqueSets/JohnEnclosure.lean) · [Finite coarea](OpaqueSets/FiniteFaceCoarea.lean) · [Polytope lower bound](OpaqueSets/FiniteHaarLower.lean) · [Limit argument](OpaqueSets/PolytopeLimit.lean)

The equilateral triangle has a separate unconditional statement. Toru Tanaka’s numerical bound for countable curve families gives a lower bound of $1.500166$ for a unit equilateral triangle with side length one. The transfer accounts for overlapping segments and uses the finite approximation for arbitrary Hausdorff-rectifiable competitors. Seven upstream Lean modules are included under the MIT license. The upstream toolchain is Lean 4.35 and this project pins 4.36. [Transfer](OpaqueSets/EquilateralInfimum.lean) · [Source and attribution](OpaqueSets/External/Tanaka/SOURCE.md)

## Verification

The independent Challenge imports Mathlib alone. The intentional statement holes occur in Challenge. The Solution and its local dependencies have been reviewed at source level. Elaboration, kernel verification and a Palomar Comparator run are outstanding.
