module

public import OpaqueSets.Slicing
public import OpaqueSets.Infimum
public import OpaqueSets.ConeVolume

/-! Reductions of the two precisely stated geometric targets. -/

@[expose] public section

namespace OpaqueSets

open MeasureTheory Set
open scoped ENNReal

theorem unitVolume_pos (m : ℕ) : 0 < unitVolume m :=
  ENNReal.toReal_pos (Metric.measure_closedBall_pos volume (0 : Space m) zero_lt_one).ne'
    MeasureTheory.measure_closedBall_lt_top.ne

/-- Passing from the two planar and slicing inputs to the manuscript's uniform
lower bound over the unrestricted class, including infinite competitors. -/
theorem sharpLower_of_planar_and_slices (Ω : ℕ → Type*) [∀ m, MeasurableSpace (Ω m)]
    (μ : ∀ m, Measure (Ω m)) (hplane : PlanarWidthEstimate (1 / 10^700))
    (hsurf : ∀ (m : ℕ) (K : Set (Space (m+2))), FullBody K →
      hmeasure (m+1) (frontier K) ≠ ∞)
    (hsections : ∀ (m : ℕ) (K B : Set (Space (m+2))) (a : Fin (m+2) → ℝ),
      FullBody K → JohnAxes K a → Rectifiable (m+1) B → BlocksLines K B →
      hmeasure (m+1) B ≠ ∞ → Nonempty (SliceData (Ω m) (μ m) K B a)) : SharpLowerClaim := by
  intro m K a hK hJ
  have hd : m + 2 - 1 = m + 1 := by omega
  have hp : 0 < penultimate a := hJ.2.1 _
  have hvol := (unitVolume_pos m).le
  have hprod : 0 ≤ longProduct a := Finset.prod_nonneg (fun i _ => (hJ.2.1 ⟨i.val, by omega⟩).le)
  have hg : 0 ≤ coefficient m (1 / 10^700) * shape a := by
    unfold coefficient shape
    positivity
  apply barrierInf_lower_of_finite (K := K) hg (by simpa only [hd] using hsurf m K hK)
  intro B hr hb hf
  rw [hd] at hr hf ⊢
  obtain ⟨D⟩ := hsections m K B a hK hJ hr hb hf
  exact competitorGap_of_slices (by positivity) hJ.2.1 hb hplane D

/-- Positive horizontal and vertical semiaxes of the model cone in dimension
m+2. The height optimizer in ConeVolume uses the same convention. -/
noncomputable def modelR (m : ℕ) : ℝ := Real.sqrt (((m:ℝ)+1)/((m:ℝ)+3))
noncomputable def modelH (m : ℕ) : ℝ := 1/((m:ℝ)+3)

/-- Remaining geometric measurements of the specific affine cone. These are
inputs about maximal ellipsoids, graph area, rectifiability and base volume.
There is no barrier optimality or excess inequality among the fields. -/
structure ConeData {m : ℕ} (a : Fin (m+2) → ℝ) where
  T : (Space (m+1) × ℝ) ≃ₗ[ℝ] Space (m+2)
  p : Space (m+2)
  ν : Measure (Space (m+1))
  finiteBase : IsFiniteMeasure ν
  slope : Space (m+1) → ℝ
  full : FullBody ((fun z => p + T z) '' unitSolidCone (Space (m+1)))
  axes : JohnAxes ((fun z => p + T z) '' unitSolidCone (Space (m+1))) a
  rect : Rectifiable (m+1) ((fun z => p + T z) '' unitConeLateral (Space (m+1)))
  side_finite : hmeasure (m+1) ((fun z => p + T z) '' unitConeLateral (Space (m+1))) ≠ ∞
  surface_finite : hmeasure (m+1) (frontier ((fun z => p + T z) '' unitSolidCone (Space (m+1)))) ≠ ∞
  integrable : Integrable (fun x => Real.sqrt (1 + (slope x)^2)) ν
  slope_bound : ∀ᵐ x ∂ν, (slope x)^2 ≤ ((shortest a / modelH m) / (penultimate a / modelR m))^2
  base_mass : ν.real univ = unitVolume (m+1) * (longProduct a * penultimate a) / (modelR m)^(m+1)
  side_area : (hmeasure (m+1)).real ((fun z => p + T z) '' unitConeLateral (Space (m+1))) =
    ∫ x, Real.sqrt (1 + (slope x)^2) ∂ν
  surface_area : (hmeasure (m+1)).real (frontier ((fun z => p + T z) '' unitSolidCone (Space (m+1)))) =
    (hmeasure (m+1)).real ((fun z => p + T z) '' unitConeLateral (Space (m+1))) + ν.real univ

/-- Existence of the indicated cone
measurements for each axis list yields the upper target with a dimension-only
constant. The status of elaboration is recorded in formalization.md. -/
theorem matchingCone_of_area_data
    (hex : ∀ (m : ℕ) (a : Fin (m+2) → ℝ), Antitone a → (∀ i, 0 < a i) →
      Nonempty (ConeData a)) : MatchingConeClaim := by
  intro m
  have hr : 0 < modelR m := by unfold modelR; positivity
  have hh : 0 < modelH m := by unfold modelH; positivity
  have hv := unitVolume_pos (m+1)
  refine ⟨unitVolume (m+1)*(modelR m)^2/(4*(modelH m)^2*(modelR m)^(m+1)), by positivity, ?_⟩
  intro a ha hpos
  obtain ⟨D⟩ := hex m a ha hpos
  letI := D.finiteBase
  refine ⟨D.T, D.p, D.full, D.axes, ?_⟩
  have hu : 0 < penultimate a := hpos _
  have upper := coneBarrierInf_upper D.T D.p D.ν D.slope _ D.integrable D.slope_bound
    D.rect D.side_finite D.surface_finite D.side_area D.surface_area
  have heq : D.ν.real univ * ((shortest a / modelH m) / (penultimate a / modelR m))^2 / 4 =
      (unitVolume (m+1)*(modelR m)^2/(4*(modelH m)^2*(modelR m)^(m+1))) * shape a := by
    rw [D.base_mass]
    calc
      _ = (unitVolume (m+1) * (longProduct a * penultimate a) / (modelR m)^(m+1)) *
          (shortest a / modelH m)^2 / (4*(penultimate a / modelR m)^2) := by
        field_simp [hu.ne', hh.ne', hr.ne'] <;> ring
      _ = _ := coneScale_area_factor m _ _ hr hh hu
  simpa only [heq] using upper

end OpaqueSets
