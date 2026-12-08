module

/- Adapted from Toru Tanaka's planar-opaque-set-bounds, commit e8b63244eae652bdfc34d297c5c00a1f73c2118e (MIT). See LICENSE in this directory. -/

public import Mathlib.Analysis.Convex.Hull
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.EMetricSpace.BoundedVariation

/-!
# Shared Core Definitions for Planar Opaque Set Lower Bounds

Minimal Mathlib-only definitions referenced by the headline theorems in `Challenge.lean`.
Keep imports and declarations byte-identical with `Challenge.lean`.
-/

set_option autoImplicit false

@[expose] public section

namespace PlanarOpaqueSets

open scoped ENNReal

/-- The Euclidean plane `ℝ²` equipped with its standard Euclidean `ℓ²` metric. -/
abbrev E2 := EuclideanSpace ℝ (Fin 2)

/-- Construct a point `(x, y)` in `E2`. -/
noncomputable def mkE2 (x y : ℝ) : E2 :=
  WithLp.toLp 2 ![x, y]

/-- Orthogonal projection of `p` onto the unit direction `(cos α, sin α)`. -/
noncomputable def proj (α : ℝ) (p : E2) : ℝ :=
  p 0 * Real.cos α + p 1 * Real.sin α

/-- `B` is an opaque set (barrier) for `K` if every line meeting `K` also meets `B`,
equivalently `proj α '' K ⊆ proj α '' B` for all angles `α`. -/
def IsOpaque (K B : Set E2) : Prop :=
  ∀ α t : ℝ, (∃ p ∈ K, proj α p = t) → ∃ q ∈ B, proj α q = t

/-- A rectifiable barrier for `K` is a countable family of continuous curves on `[0, 1]` whose
union is opaque for `K`. -/
structure RectifiableBarrier (K : Set E2) where
  curve : ℕ → ℝ → E2
  continuous_curve : ∀ n, ContinuousOn (curve n) (Set.Icc 0 1)
  opaque_union : IsOpaque K (⋃ n, curve n '' Set.Icc 0 1)

/-- Parametrized total Euclidean variation length of a rectifiable barrier via `eVariationOn`
(self-overlaps and overlaps between curves are counted with multiplicity; equals `⊤` if divergent). -/
noncomputable def RectifiableBarrier.length {K : Set E2} (B : RectifiableBarrier K) : ℝ≥0∞ :=
  ∑' n, eVariationOn (B.curve n) (Set.Icc 0 1)

/-- Centered unit square `[-1/2, 1/2]²` (side length `1`, perimeter `4`, Jones bound `2`). -/
noncomputable def unitSquare : Set E2 :=
  {p | |p 0| ≤ 1 / 2 ∧ |p 1| ≤ 1 / 2}

/-- Closed unit disk `{p | ‖p‖ ≤ 1}` (radius `1`, perimeter `2π`, Jones bound `π`). -/
noncomputable def unitDisk : Set E2 :=
  Metric.closedBall (0 : E2) 1

/-- Unit equilateral triangle with vertices `(0, 0)`, `(1, 0)`, `(1/2, √3 / 2)`
(side length `1`, perimeter `3`, Jones bound `3/2`). -/
noncomputable def unitEquilateralTriangle : Set E2 :=
  convexHull ℝ ({mkE2 0 0, mkE2 1 0, mkE2 (1 / 2) (Real.sqrt 3 / 2)} : Set E2)

end PlanarOpaqueSets
