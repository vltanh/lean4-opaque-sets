module

public import OpaqueSets.Geometry
public import OpaqueSets.Scalar

/-!
# Integration of planar section deficits

The implication below uses actual affine isometric charts, Hausdorff measures
and Euclidean planar widths. Its geometric inputs include a representation
of almost all plane sections, coarea for the given competitor and the
boundary, the radial mass estimate, and the second moment of a projection
minor. The lemma integrates the pointwise width/diameter estimate over the
offset and direction spaces. It does not supply these geometric inputs.
-/

@[expose] public section

namespace OpaqueSets

open MeasureTheory Set
open scoped ENNReal InnerProductSpace

/-- Minimum width measured in all Euclidean unit normal directions. -/
noncomputable def planeWidth (L : Set (Space 2)) : ℝ :=
  sInf {w | ∃ u : Space 2, ‖u‖ = 1 ∧
    w = sSup ((fun x => ⟪u, x⟫_ℝ) '' L) - sInf ((fun x => ⟪u, x⟫_ℝ) '' L)}

/-- Width/diameter bound for the full class of finite planar competitors. -/
def PlanarWidthEstimate (C : ℝ) : Prop :=
  ∀ L T : Set (Space 2), FullBody L → Rectifiable 1 T →
    hmeasure 1 T ≠ ⊤ → BlocksLines L T →
    C * (planeWidth L)^2 / (8 * Metric.diam L) ≤
      (hmeasure 1).real T - (hmeasure 1).real (frontier L) / 2

abbrev PlaneChart (m : ℕ) := Space 2 →ᵃⁱ[ℝ] Space (m + 2)

/-- Section length minus half of its planar boundary length. -/
noncomputable def sectionExcess {m : ℕ} (K B : Set (Space (m+2)))
    (e : PlaneChart m) : ℝ :=
  (hmeasure 1).real (e ⁻¹' B) - (hmeasure 1).real (frontier (e ⁻¹' K)) / 2

/-- Geometric inputs for one competitor. For a genuine disintegration, directions
are Haar-distributed planes and offsets `Space m` parametrize their orthogonal
complements isometrically. The factor in `coarea` is the same for competitor
and surface. The radial profile vanishes outside the projected John ellipse;
directions with zero minor require no diameter upper bound. -/
structure SliceData {m : ℕ} (Ω : Type*) [MeasurableSpace Ω] (μ : Measure Ω)
    (K B : Set (Space (m+2))) (a : Fin (m+2) → ℝ) where
  chart : Ω → Space m → PlaneChart m
  minor : Ω → ℝ
  profile : Ω → Space m → ℝ
  factor : ℝ
  factor_pos : 0 < factor
  factor_le_one : factor ≤ 1
  minor_nonneg : ∀ ω, 0 ≤ minor ω
  profile_nonneg : ∀ ω y, 0 ≤ profile ω y
  barrier_finite : hmeasure (m+1) B ≠ ⊤
  boundary_finite : hmeasure (m+1) (frontier K) ≠ ⊤
  sections : ∀ᵐ ω ∂μ, ∀ᵐ y ∂(volume : Measure (Space m)),
    let L := (chart ω y) ⁻¹' K
    let T := (chart ω y) ⁻¹' B
    (L = ∅ ∧ profile ω y = 0) ∨
      (FullBody L ∧ Rectifiable 1 T ∧ hmeasure 1 T ≠ ⊤ ∧ 0 < Metric.diam L ∧
       4 * (shortest a)^2 * profile ω y ≤ (planeWidth L)^2 ∧
       Metric.diam L * minor ω ≤ 2 * ((m : ℝ) + 2) * penultimate a)
  profile_mass : ∀ᵐ ω ∂μ,
    (2 / ((m : ℝ) + 2) * unitVolume m * longProduct a) * minor ω ≤
      ∫ y, profile ω y
  minor_moment : (∫ ω, (minor ω)^2 ∂μ) = 1 / ((m + 2).choose 2 : ℝ)
  inner_integrable : ∀ᵐ ω ∂μ, Integrable (fun y => sectionExcess K B (chart ω y))
  outer_integrable : Integrable (fun ω => ∫ y, sectionExcess K B (chart ω y)) μ
  coarea : (∫ ω, (∫ y, sectionExcess K B (chart ω y)) ∂μ) =
    factor * ((hmeasure (m+1)).real B - (hmeasure (m+1)).real (frontier K) / 2)

/-- Combining the pointwise estimates before integration. No division by the
minor is needed, including when the plane projection has rank less than two. -/
theorem slicedWidthArithmetic {C s p n j r w d : ℝ}
    (hc : 0 ≤ C) (hp : 0 < p) (hn : 0 < n) (hj : 0 ≤ j)
    (hd : 0 < d) (hw : 4 * s^2 * r ≤ w^2) (hz : d * j ≤ 2 * n * p) :
    (C * s^2 / (4 * n * p) * j) * r ≤ C * w^2 / (8 * d) := by
  have hpair := mul_le_mul hw hz (mul_nonneg hd.le hj) (sq_nonneg w)
  have hpairC := mul_le_mul_of_nonneg_left hpair hc
  calc
    (C * s^2 / (4 * n * p) * j) * r = (C * s^2 * j * r) / (4 * n * p) := by ring
    _ ≤ C * w^2 / (8 * d) := by
      apply (div_le_div_iff₀ (by positivity) (by positivity)).2
      nlinarith only [hpairC]

/-- The paper's exact coefficient for this competitor, conditional on its
geometric section data and the planar width theorem. -/
theorem competitorGap_of_slices {m : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    {μ : Measure Ω} {K B : Set (Space (m+2))} {a : Fin (m+2) → ℝ}
    {C : ℝ} (hc : 0 ≤ C) (ha : ∀ i, 0 < a i)
    (hblock : BlocksLines K B) (hplanar : PlanarWidthEstimate C)
    (D : SliceData Ω μ K B a) :
    coefficient m C * shape a ≤
      (hmeasure (m+1)).real B - (hmeasure (m+1)).real (frontier K) / 2 := by
  let A := C * (shortest a)^2 / (4 * ((m : ℝ) + 2) * penultimate a)
  let V := 2 / ((m : ℝ) + 2) * unitVolume m * longProduct a
  have hn : 0 < (m : ℝ) + 2 := by positivity
  have hp : 0 < penultimate a := ha _
  have hv : 0 ≤ unitVolume m := ENNReal.toReal_nonneg
  have hprod : 0 ≤ longProduct a := by
    unfold longProduct
    exact Finset.prod_nonneg (fun i _ => (ha _).le)
  have hA : 0 ≤ A := by dsimp [A]; positivity
  have hV : 0 ≤ V := by dsimp [V]; positivity
  have main : ∀ᵐ ω ∂μ,
      (A * V) * (D.minor ω)^2 ≤ ∫ y, sectionExcess K B (D.chart ω y) := by
    filter_upwards [D.sections, D.inner_integrable, D.profile_mass] with ω hsec hint hmass
    have hj := D.minor_nonneg ω
    have hpoint : ∀ᵐ y ∂(volume : Measure (Space m)),
        (A * D.minor ω) * D.profile ω y ≤ sectionExcess K B (D.chart ω y) := by
      filter_upwards [hsec] with y hy
      rcases hy with ⟨hL, hr⟩ | ⟨hbody, hrect, hfin, hd, hw, hz⟩
      · have hnonneg : 0 ≤ (hmeasure 1).real ((D.chart ω y) ⁻¹' B) :=
          ENNReal.toReal_nonneg
        simpa [sectionExcess, hL, hr] using hnonneg
      · exact (slicedWidthArithmetic hc hp hn hj hd hw hz).trans
          (hplanar _ _ hbody hrect hfin (blocksLines_section hblock (D.chart ω y)))
    have hIntegral := integral_mono_of_nonneg
      (ae_of_all (volume : Measure (Space m)) (fun y =>
        mul_nonneg (mul_nonneg hA hj) (D.profile_nonneg ω y))) hint hpoint
    rw [integral_const_mul] at hIntegral
    calc
      (A * V) * (D.minor ω)^2 = (A * D.minor ω) * (V * D.minor ω) := by ring
      _ ≤ (A * D.minor ω) * (∫ y, D.profile ω y) :=
        mul_le_mul_of_nonneg_left hmass (mul_nonneg hA hj)
      _ ≤ _ := hIntegral
  have hBoth := integral_mono_of_nonneg
    (ae_of_all μ (fun ω => mul_nonneg (mul_nonneg hA hV) (sq_nonneg (D.minor ω))))
    D.outer_integrable main
  rw [integral_const_mul, D.minor_moment, D.coarea] at hBoth
  have hchoose : 0 < ((m + 2).choose 2 : ℝ) := by
    exact_mod_cast (Nat.choose_pos (show 2 ≤ m + 2 by omega))
  have heq : (A * V) * (1 / ((m + 2).choose 2 : ℝ)) = coefficient m C * shape a := by
    dsimp only [A, V, coefficient, shape]
    field_simp [hn.ne', hp.ne', hchoose.ne'] <;> ring
  have htarget : 0 ≤ coefficient m C * shape a := by
    rw [← heq]
    positivity
  rw [heq] at hBoth
  exact unnormalizeGap _ _ _ _ D.factor_pos D.factor_le_one htarget hBoth

end OpaqueSets
