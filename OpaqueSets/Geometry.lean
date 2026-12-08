module

public import OpaqueSets.Cone

/-! The barrier class and the two inequalities of the manuscript. -/

@[expose] public section

namespace OpaqueSets

open MeasureTheory Set
open scoped ENNReal BigOperators

abbrev Space (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Normalized Hausdorff measure, agreeing with volume in its own dimension. -/
noncomputable abbrev hmeasure (k : ℕ) {d : ℕ} : Measure (Space d) :=
  Measure.euclideanHausdorffMeasure k

/-- Hausdorff measurability and coverage, up to a null remainder, by countably
many Lipschitz images of subsets of Euclidean k-space. -/
def Rectifiable (k : ℕ) {d : ℕ} (B : Set (Space d)) : Prop :=
  NullMeasurableSet B (hmeasure k) ∧
  ∃ (D : ℕ → Set (Space k)) (f : ℕ → Space k → Space d),
    (∀ i, ∃ M : NNReal, LipschitzOnWith M (f i) (D i)) ∧
    hmeasure k (B \ ⋃ i, f i '' D i) = 0

/-- Compact convex bodies with nonempty Euclidean interior. -/
def FullBody {d : ℕ} (K : Set (Space d)) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty

/-- Optimal barrier measure including infinite competitors. -/
noncomputable def barrierInf {d : ℕ} (K : Set (Space d)) : ℝ≥0∞ :=
  sInf {z | ∃ B : Set (Space d), Rectifiable (d - 1) B ∧
    BlocksLines K B ∧ hmeasure (d - 1) B = z}

/-- Euclidean volume of the closed unit ball, including dimension zero. -/
noncomputable def unitVolume (d : ℕ) : ℝ :=
  volume.real (Metric.closedBall (0 : Space d) 1)

/-- Work in dimension m+2, so the empty product convention also covers the plane. -/
noncomputable def longProduct {m : ℕ} (a : Fin (m + 2) → ℝ) : ℝ :=
  ∏ i : Fin m, a ⟨i.val, by omega⟩

def penultimate {m : ℕ} (a : Fin (m + 2) → ℝ) : ℝ := a ⟨m, by omega⟩
def shortest {m : ℕ} (a : Fin (m + 2) → ℝ) : ℝ := a ⟨m + 1, by omega⟩

noncomputable def shape {m : ℕ} (a : Fin (m + 2) → ℝ) : ℝ :=
  longProduct a * (shortest a)^2 / penultimate a

/-- Maximal-volume inscribed ellipsoid, with axes in decreasing order. The
competing ellipsoids may have any center, orientation and positive axis lengths. -/
def JohnAxes {d : ℕ} (K : Set (Space d)) (a : Fin d → ℝ) : Prop :=
  Antitone a ∧ (∀ i, 0 < a i) ∧
  ∃ (c : Space d) (U : Space d ≃ₗᵢ[ℝ] Space d),
    let E := {x : Space d | ∑ i, (((U (x - c)) i) / a i)^2 ≤ 1}
    E ⊆ K ∧ ∀ (T : Space d ≃ₗ[ℝ] Space d) (p : Space d),
      let E' := (fun z => p + T z) '' Metric.closedBall (0 : Space d) 1
      E' ⊆ K → volume E' ≤ volume E

noncomputable def coefficient (m : ℕ) (C : ℝ) : ℝ :=
  C * unitVolume m / (2 * ((m : ℝ) + 2)^2 * ((m + 2).choose 2 : ℝ))

/-- The paper's unconditional, quantitative LOWER claim. This is a proposition
stating the research target. A definition supplies no proof of the target. -/
def SharpLowerClaim : Prop :=
  ∀ (m : ℕ) (K : Set (Space (m+2))) (a : Fin (m+2) → ℝ),
    FullBody K → JohnAxes K a →
      hmeasure (m+1) (frontier K) / 2 +
        ENNReal.ofReal (coefficient m (1 / 10^700) * shape a) ≤ barrierInf K

/-- The paper's matching UPPER claim, uniformly for each prescribed ordered
list of axes. The body is an affine image of the solid Euclidean cone. -/
def MatchingConeClaim : Prop :=
  ∀ m : ℕ, ∃ C : ℝ, 0 < C ∧ ∀ a : Fin (m+2) → ℝ,
    Antitone a → (∀ i, 0 < a i) →
    ∃ (T : (Space (m+1) × ℝ) ≃ₗ[ℝ] Space (m+2)) (p : Space (m+2)),
      let K := (fun z => p + T z) '' unitSolidCone (Space (m+1))
      FullBody K ∧ JohnAxes K a ∧
        barrierInf K ≤ hmeasure (m+1) (frontier K) / 2 + ENNReal.ofReal (C * shape a)

/-- Pulling both sets back to an affine two-plane preserves all-line opacity.
This includes planes tangent to the body. -/
theorem blocksLines_section {d : ℕ} {K B : Set (Space d)} (h : BlocksLines K B)
    (e : Space 2 →ᵃⁱ[ℝ] Space d) : BlocksLines (e ⁻¹' K) (e ⁻¹' B) := by
  intro p hp v hv
  have hv' : e.linearIsometry v ≠ 0 := by
    intro hz
    apply hv
    apply e.linearIsometry.injective
    simpa only [map_zero] using hz
  obtain ⟨t, ht⟩ := h (e p) hp (e.linearIsometry v) hv'
  refine ⟨t, ?_⟩
  change e (p + t • v) ∈ B
  have he : e (t • v + p) = e.linearIsometry (t • v) + e p := e.map_vadd p (t • v)
  rw [add_comm p, he, map_smul, add_comm]
  exact ht

end OpaqueSets
