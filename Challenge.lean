module

public import Mathlib

/-! Affine line incidence, a cone barrier, and the reductions used in the
shape-dependent Jones-gap manuscript. The last two theorems have explicit
geometric hypotheses. Their conclusions are the two unrestricted research targets. -/

@[expose] public section

open MeasureTheory Set
open scoped ENNReal BigOperators InnerProductSpace

namespace OpaqueSets

/-- Every line through a point of the target meets the barrier. -/
def BlocksLines {V : Type*} [AddCommGroup V] [Module ℝ V] (K B : Set V) : Prop :=
  ∀ p ∈ K, ∀ v : V, v ≠ 0 → ∃ t : ℝ, p + t • v ∈ B

/-- Solid unit cone over the closed norm ball. -/
def unitSolidCone (E : Type*) [NormedAddCommGroup E] : Set (E × ℝ) :=
  {p | 0 ≤ p.2 ∧ ‖p.1‖ + p.2 ≤ 1}

/-- Lateral surface, including the rim and the apex. -/
def unitConeLateral (E : Type*) [NormedAddCommGroup E] : Set (E × ℝ) :=
  {p | 0 ≤ p.2 ∧ ‖p.1‖ + p.2 = 1}

/-- Euclidean coordinate space with its Euclidean norm. -/
abbrev Space (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Normalized Hausdorff measure. -/
noncomputable abbrev hmeasure (k : ℕ) {d : ℕ} : Measure (Space d) :=
  Measure.euclideanHausdorffMeasure k

/-- Measurable for Hausdorff measure and countably Lipschitz-covered up to a null remainder. -/
def Rectifiable (k : ℕ) {d : ℕ} (B : Set (Space d)) : Prop :=
  NullMeasurableSet B (hmeasure k) ∧
  ∃ (D : ℕ → Set (Space k)) (f : ℕ → Space k → Space d),
    (∀ i, ∃ M : NNReal, LipschitzOnWith M (f i) (D i)) ∧
    hmeasure k (B \ ⋃ i, f i '' D i) = 0

/-- A compact convex set with nonempty interior. -/
def FullBody {d : ℕ} (K : Set (Space d)) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty

/-- Extended-real infimum over all admissible all-line barriers. -/
noncomputable def barrierInf {d : ℕ} (K : Set (Space d)) : ℝ≥0∞ :=
  sInf {z | ∃ B : Set (Space d), Rectifiable (d - 1) B ∧
    BlocksLines K B ∧ hmeasure (d - 1) B = z}

/-- Volume of the closed unit ball. -/
noncomputable def unitVolume (d : ℕ) : ℝ :=
  volume.real (Metric.closedBall (0 : Space d) 1)

/-- Product of the first m semiaxes in dimension m+2. -/
noncomputable def longProduct {m : ℕ} (a : Fin (m + 2) → ℝ) : ℝ :=
  ∏ i : Fin m, a ⟨i.val, by omega⟩

/-- Second-shortest ordered semiaxis. -/
def penultimate {m : ℕ} (a : Fin (m + 2) → ℝ) : ℝ := a ⟨m, by omega⟩

/-- Shortest ordered semiaxis. -/
def shortest {m : ℕ} (a : Fin (m + 2) → ℝ) : ℝ := a ⟨m + 1, by omega⟩

/-- John-axis scale of the additive excess. -/
noncomputable def shape {m : ℕ} (a : Fin (m + 2) → ℝ) : ℝ :=
  longProduct a * (shortest a)^2 / penultimate a

/-- Ordered semiaxes of an inscribed ellipsoid of maximal volume among all inscribed ellipsoids. -/
def JohnAxes {d : ℕ} (K : Set (Space d)) (a : Fin d → ℝ) : Prop :=
  Antitone a ∧ (∀ i, 0 < a i) ∧
  ∃ (c : Space d) (U : Space d ≃ₗᵢ[ℝ] Space d),
    let E := {x : Space d | ∑ i, (((U (x - c)) i) / a i)^2 ≤ 1}
    E ⊆ K ∧ ∀ (T : Space d ≃ₗ[ℝ] Space d) (p : Space d),
      let E' := (fun z => p + T z) '' Metric.closedBall (0 : Space d) 1
      E' ⊆ K → volume E' ≤ volume E

/-- The dimension-dependent slicing coefficient for planar constant C. -/
noncomputable def coefficient (m : ℕ) (C : ℝ) : ℝ :=
  C * unitVolume m / (2 * ((m : ℝ) + 2)^2 * ((m + 2).choose 2 : ℝ))

/-- The unconditional LOWER target of the paper. It appears as the conclusion of a conditional theorem below. -/
def SharpLowerClaim : Prop :=
  ∀ (m : ℕ) (K : Set (Space (m+2))) (a : Fin (m+2) → ℝ),
    FullBody K → JohnAxes K a →
      hmeasure (m+1) (frontier K) / 2 +
        ENNReal.ofReal (coefficient m (1 / 10^700) * shape a) ≤ barrierInf K

/-- The unconditional UPPER target for every prescribed axis list. It appears as the conclusion of a conditional theorem below. -/
def MatchingConeClaim : Prop :=
  ∀ m : ℕ, ∃ C : ℝ, 0 < C ∧ ∀ a : Fin (m+2) → ℝ,
    Antitone a → (∀ i, 0 < a i) →
    ∃ (T : (Space (m+1) × ℝ) ≃ₗ[ℝ] Space (m+2)) (p : Space (m+2)),
      let K := (fun z => p + T z) '' unitSolidCone (Space (m+1))
      FullBody K ∧ JohnAxes K a ∧
        barrierInf K ≤ hmeasure (m+1) (frontier K) / 2 + ENNReal.ofReal (C * shape a)

/-- Minimum directional width in the Euclidean plane. -/
noncomputable def planeWidth (L : Set (Space 2)) : ℝ :=
  sInf {w | ∃ u : Space 2, ‖u‖ = 1 ∧
    w = sSup ((fun x => ⟪u, x⟫_ℝ) '' L) - sInf ((fun x => ⟪u, x⟫_ℝ) '' L)}

/-- The quantitative lower estimate required for finite planar barriers. -/
def PlanarWidthEstimate (C : ℝ) : Prop :=
  ∀ L T : Set (Space 2), FullBody L → Rectifiable 1 T →
    hmeasure 1 T ≠ ⊤ → BlocksLines L T →
    C * (planeWidth L)^2 / (8 * Metric.diam L) ≤
      (hmeasure 1).real T - (hmeasure 1).real (frontier L) / 2

/-- Affine isometric parametrization of a two-plane. -/
abbrev PlaneChart (m : ℕ) := Space 2 →ᵃⁱ[ℝ] Space (m + 2)

/-- Sectional barrier length less half the sectional perimeter. -/
noncomputable def sectionExcess {m : ℕ} (K B : Set (Space (m+2)))
    (e : PlaneChart m) : ℝ :=
  (hmeasure 1).real (e ⁻¹' B) - (hmeasure 1).real (frontier (e ⁻¹' K)) / 2

/-- Explicit regularity, width, diameter, integration and coarea hypotheses for one ambient competitor. -/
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

/-- Averaged coarea, integrability, and almost-everywhere regularity of the actual sections of one competitor. -/
structure FixedBodyCoarea {m : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) (chart : Ω → Space m → PlaneChart m)
    (K B : Set (Space (m+2))) where
  factor : ℝ
  pos : 0 < factor
  le_one : factor ≤ 1
  regular : ∀ᵐ ω ∂μ, ∀ᵐ y ∂(volume : Measure (Space m)),
    let L := (chart ω y) ⁻¹' K
    let T := (chart ω y) ⁻¹' B
    L = ∅ ∨ (FullBody L ∧ Rectifiable 1 T ∧ hmeasure 1 T ≠ ⊤ ∧ 0 < Metric.diam L)
  inner_integrable : ∀ᵐ ω ∂μ, Integrable (fun y => sectionExcess K B (chart ω y))
  outer_integrable : Integrable (fun ω => ∫ y, sectionExcess K B (chart ω y)) μ
  coarea : (∫ ω, (∫ y, sectionExcess K B (chart ω y)) ∂μ) =
    factor * ((hmeasure (m+1)).real B - (hmeasure (m+1)).real (frontier K) / 2)

/-- Radial semiaxis of the model axial ellipsoid. -/
noncomputable def modelR (m : ℕ) : ℝ := Real.sqrt (((m:ℝ)+1)/((m:ℝ)+3))

/-- Vertical semiaxis of the model axial ellipsoid. -/
noncomputable def modelH (m : ℕ) : ℝ := 1/((m:ℝ)+3)

/-- The measured cone and the geometric identities used in the upper reduction. -/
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

/-- Euclidean line-space density in the slope chart. -/
noncomputable def slopeWeight (m : ℝ) : ℝ := 1 / ((1 + m^2) * Real.sqrt (1 + m^2))

/-- Nonnegative line integral in slope and intercept. -/
noncomputable def lineMass (f : ℝ → ℝ → ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ m : ℝ, ENNReal.ofReal (slopeWeight m) * ∫⁻ b : ℝ, f m b

/-- Line with equation x + m y = b. -/
def slopeLine (m b : ℝ) : Set (ℝ × ℝ) := {p | p.1 + m*p.2 = b}

/-- Coordinate stretch by the two supplied factors. -/
noncomputable def stretchPoint (s S : ℝ) (p : ℝ × ℝ) : ℝ × ℝ := (s*p.1,S*p.2)

/-- Truncated intersection count minus the target-line incidence indicator. -/
noncomputable def incidenceExcess (K B : Set (ℝ × ℝ)) (m b : ℝ) : ℝ≥0∞ := by
  classical
  exact ((B ∩ slopeLine m b).encard : ℝ≥0∞) - (if (K ∩ slopeLine m b).Nonempty then 1 else 0)

/-- Ellipsoid with axial center and equal horizontal semiaxes, parametrized by a unit ball. -/
def coneAxialEllipsoid (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (r h d : ℝ) : Set (E × ℝ) :=
  (fun p : E × ℝ => (r • p.1, d + h*p.2)) ''
    {p : E × ℝ | ‖p.1‖^2 + p.2^2 ≤ 1}

namespace Palomar

/-- Under a positive coordinate stretch the integrated incidence excess is multiplied by at least the small semiaxis squared divided by the large semiaxis. -/
theorem affine_incidence_excess {s S : ℝ} (hs : 0 < s) (horder : s ≤ S) (K B : Set (ℝ × ℝ)) :
    ENNReal.ofReal (s^2/S) * lineMass (incidenceExcess K B) ≤
      lineMass (incidenceExcess (stretchPoint s S '' K) (stretchPoint s S '' B)) := by
  sorry

/-- The lateral surface alone meets every line through the solid cone. -/
theorem lateral_surface_blocks (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    BlocksLines (unitSolidCone E) (unitConeLateral E) := by
  sorry

/-- For a Euclidean base of dimension k+1 the stated axial ellipsoid maximizes the semiaxis product among inscribed axially symmetric ellipsoids. The formula applies to normed bases with a unit vector. -/
theorem optimal_axial_ellipsoid {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (e : E) (he : ‖e‖ = 1) (k : ℕ) :
    let b : ℝ := 1/((k : ℝ)+3)
    let R := Real.sqrt (((k : ℝ)+1)/((k : ℝ)+3))
    coneAxialEllipsoid E R b b ⊆ unitSolidCone E ∧
      ∀ r h d : ℝ, 0 ≤ r → 0 ≤ h → coneAxialEllipsoid E r h d ⊆ unitSolidCone E →
        h*r^(k+1) ≤ b*R^(k+1) := by
  sorry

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
  sorry

/-- An affine section of an ellipsoid is a translate of a homothetic central section. The formula includes tangency. -/
theorem ellipsoid_section {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (T : E ≃ₗ[ℝ] E) (P : Submodule ℝ E) (y : E) :
    ∃ c : E, y - c ∈ P ∧
      (∀ v ∈ P, ‖T (c+v)‖^2 = ‖T c‖^2 + ‖T v‖^2) ∧
      (‖T c‖ ≤ 1 → {v : E | v ∈ P ∧ ‖T (c+v)‖ ≤ 1} =
        (fun v : E => Real.sqrt (1-‖T c‖^2) • v) '' {v : E | v ∈ P ∧ ‖T v‖ ≤ 1}) := by
  sorry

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
  sorry

/-- The planar width estimate and the listed section data for each finite competitor imply the paper’s quantitative unrestricted lower bound. -/
theorem conditional_sharp_lower (Ω : ℕ → Type*) [∀ m, MeasurableSpace (Ω m)]
    (μ : ∀ m, Measure (Ω m)) (hplane : PlanarWidthEstimate (1 / 10^700))
    (hsurf : ∀ (m : ℕ) (K : Set (Space (m+2))), FullBody K →
      hmeasure (m+1) (frontier K) ≠ ∞)
    (hsections : ∀ (m : ℕ) (K B : Set (Space (m+2))) (a : Fin (m+2) → ℝ),
      FullBody K → JohnAxes K a → Rectifiable (m+1) B → BlocksLines K B →
      hmeasure (m+1) B ≠ ∞ → Nonempty (SliceData (Ω m) (μ m) K B a)) : SharpLowerClaim := by
  sorry

/-- The listed ellipsoid and graph measurements for each prescribed axis list imply the matching upper bound. -/
theorem conditional_matching_cone
    (hex : ∀ (m : ℕ) (a : Fin (m+2) → ℝ), Antitone a → (∀ i, 0 < a i) →
      Nonempty (ConeData a)) : MatchingConeClaim := by
  sorry

end Palomar

end OpaqueSets
