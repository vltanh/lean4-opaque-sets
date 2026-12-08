module

public import OpaqueSets.Reduction
public import OpaqueSets.AffineExcess
public import OpaqueSets.MinorMoment
public import OpaqueSets.Uniform
public import OpaqueSets.EllipsoidSection
public import OpaqueSets.PlanarTriangles
public import OpaqueSets.FixedBody
public import OpaqueSets.NormalizedBodies

public section

open MeasureTheory Set
open scoped ENNReal BigOperators InnerProductSpace

namespace OpaqueSets

namespace Palomar

/-- Under a positive coordinate stretch the integrated incidence excess is multiplied by at least the small semiaxis squared divided by the large semiaxis. -/
theorem affine_incidence_excess {s S : ℝ} (hs : 0 < s) (horder : s ≤ S) (K B : Set (ℝ × ℝ)) :
    ENNReal.ofReal (s^2/S) * lineMass (incidenceExcess K B) ≤
      lineMass (incidenceExcess (stretchPoint s S '' K) (stretchPoint s S '' B)) := by
  exact stretchIncidenceExcess hs horder K B

/-- The lateral surface alone meets every line through the solid cone. -/
theorem lateral_surface_blocks (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    BlocksLines (unitSolidCone E) (unitConeLateral E) := by
  exact coneLateral_blocksLines E

/-- For a Euclidean base of dimension k+1 the stated axial ellipsoid maximizes the semiaxis product among inscribed axially symmetric ellipsoids. The formula applies to normed bases with a unit vector. -/
theorem optimal_axial_ellipsoid {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (e : E) (he : ‖e‖ = 1) (k : ℕ) :
    let b : ℝ := 1/((k : ℝ)+3)
    let R := Real.sqrt (((k : ℝ)+1)/((k : ℝ)+3))
    coneAxialEllipsoid E R b b ⊆ unitSolidCone E ∧
      ∀ r h d : ℝ, 0 ≤ r → 0 ≤ h → coneAxialEllipsoid E r h d ⊆ unitSolidCone E →
        h*r^(k+1) ≤ b*R^(k+1) := by
  exact inscribed_cone_axis_product e he k

/-- In an almost surely orthonormal random two-frame, equal mean squared coordinate minors have mean one over the binomial coefficient. -/
theorem coordinate_minor_moment {Ω I : Type*} [MeasurableSpace Ω] [Fintype I]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (u v : Ω → I → ℝ)
    (i₀ j₀ : I) (hpair : i₀ ≠ j₀)
    (hframe : ∀ᵐ x ∂μ, (∑ i, (u x i)^2) = 1 ∧
      (∑ i, (v x i)^2) = 1 ∧ (∑ i, u x i*v x i) = 0)
    (hint : ∀ i j, Integrable (fun x => (u x i*v x j-u x j*v x i)^2) μ)
    (hsym : ∀ i j a b : I, i ≠ j → a ≠ b →
      (∫ x, (u x i*v x j-u x j*v x i)^2 ∂μ) =
        ∫ x, (u x a*v x b-u x b*v x a)^2 ∂μ) :
    ((Fintype.card I).choose 2 : ℝ) *
      (∫ x, (u x i₀*v x j₀-u x j₀*v x i₀)^2 ∂μ) = 1 := by
  exact frame_minor_second_moment μ u v i₀ j₀ hpair hframe hint hsym

/-- An affine section of an ellipsoid is a translate of a homothetic central section. The formula includes tangency. -/
theorem ellipsoid_section {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (T : E ≃ₗ[ℝ] E) (P : Submodule ℝ E) (y : E) :
    ∃ c : E, y - c ∈ P ∧
      (∀ v ∈ P, ‖T (c+v)‖^2 = ‖T c‖^2 + ‖T v‖^2) ∧
      (‖T c‖ ≤ 1 → {v : E | v ∈ P ∧ ‖T (c+v)‖ ≤ 1} =
        (fun v : E => Real.sqrt (1-‖T c‖^2) • v) '' {v : E | v ∈ P ∧ ‖T v‖ ≤ 1}) := by
  exact ellipsoid_section_homothety T P y

/-- For every full-dimensional compact convex body, a positive planar width bound and averaged rectifiable slicing give a common positive gap for the infimum over all barriers. -/
theorem conditional_fixed_body_gap {m : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {K : Set (Space (m+2))}
    (hK : FullBody K) (hS : hmeasure (m+1) (frontier K) ≠ ⊤)
    {C : ℝ} (hC : 0 < C) (hplanar : PlanarWidthEstimate C)
    (hcharts : ∀ c : Space (m+2), ∃ chart : Ω → Space m → PlaneChart m,
      (∀ ω y, dist (chart ω y 0) c ≤ ‖y‖) ∧
      ∀ B : Set (Space (m+2)), Rectifiable (m+1) B → BlocksLines K B →
        hmeasure (m+1) B ≠ ⊤ → Nonempty (FixedBodyCoarea μ chart K B)) :
    ∃ g : ℝ, 0 < g ∧
      hmeasure (m+1) (frontier K) / 2 + ENNReal.ofReal g ≤ barrierInf K := by
  exact fullBody_exists_gap_of_planar_and_coarea μ hK hS hC hplanar hcharts

/-- The planar width estimate and the listed section data for each finite competitor imply the paper’s quantitative unrestricted lower bound. -/
theorem conditional_sharp_lower (Ω : ℕ → Type*) [∀ m, MeasurableSpace (Ω m)]
    (μ : ∀ m, Measure (Ω m)) (hplane : PlanarWidthEstimate (1 / 10^700))
    (hsurf : ∀ (m : ℕ) (K : Set (Space (m+2))), FullBody K →
      hmeasure (m+1) (frontier K) ≠ ∞)
    (hsections : ∀ (m : ℕ) (K B : Set (Space (m+2))) (a : Fin (m+2) → ℝ),
      FullBody K → JohnAxes K a → Rectifiable (m+1) B → BlocksLines K B →
      hmeasure (m+1) B ≠ ∞ → Nonempty (SliceData (Ω m) (μ m) K B a)) : SharpLowerClaim := by
  exact sharpLower_of_planar_and_slices Ω μ hplane hsurf hsections

/-- The listed ellipsoid and graph measurements for each prescribed axis list imply the matching upper bound. -/
theorem conditional_matching_cone
    (hex : ∀ (m : ℕ) (a : Fin (m+2) → ℝ), Antitone a → (∀ i, 0 < a i) →
      Nonempty (ConeData a)) : MatchingConeClaim := by
  exact matchingCone_of_area_data hex

end Palomar

end OpaqueSets
