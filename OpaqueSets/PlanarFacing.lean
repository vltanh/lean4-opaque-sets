module

public import OpaqueSets.PlanarExterior

/-! A pair of genuinely separated disks containing sufficiently nonhorizontal
barrier pieces loses projected length when the two groups cross. -/

@[expose] public section

namespace OpaqueSets

open PlanarOpaqueSets MeasureTheory Set
open scoped ENNReal BigOperators

private theorem shadow_variation (s : Seg) (α β : ℝ) :
    s.projLen β - s.projLen α ≤ s.len * |α-β| := by
  have h := abs_sub_abs_le_abs_sub (proj β (s.b-s.a)) (proj α (s.b-s.a))
  rw [abs_sub_comm (proj β (s.b-s.a))] at h
  have hh := h.trans (abs_proj_sub_le α β (s.b-s.a))
  rw [← dist_eq_norm, dist_comm s.b s.a] at hh
  simpa only [Seg.projLen,proj_sub,Seg.len] using hh

private theorem projected_near (α : ℝ) {p c : Space 2} {r : ℝ}
    (hp : p ∈ Metric.closedBall c r) : |proj α p - proj α c| ≤ r := by
  rw [← proj_sub]
  exact (abs_proj_le_norm _ _).trans (by simpa only [← dist_eq_norm] using Metric.mem_closedBall.mp hp)

private theorem scaled_list_lengths (k : ℝ) (F : List Seg) :
    (F.map (fun s => k*s.len)).sum = k*totalLen F := by
  induction F with
  | nil => simp [totalLen]
  | cons s F ih => simpa only [totalLen,List.map_cons,List.sum_cons,mul_add] using
      congrArg (fun z => k*s.len+z) ih

/-- Crossing loss for two disks with separatingly separated centers. Every
member of the two lists has vertical projection at least 2δ times its
length. On a window of angular half-width δ it therefore contributes at
least δ times its length to the crossing estimate. -/
theorem oriented_facing_disks_saving (A B : List Seg) (c : Space 2) (φ : ℝ)
    {r d δ η : ℝ} (hr : 0 ≤ r) (hd : 0 < d) (hδ : 0 < δ) (hη : 0 < η)
    (hencA : ∀ s ∈ A, s.toSet ⊆ Metric.closedBall c r)
    (hencB : ∀ s ∈ B, s.toSet ⊆ Metric.closedBall (c + d • dirVec φ) r)
    (hangA : ∀ s ∈ A, 2*δ*s.len ≤ s.projLen (φ + Real.pi/2))
    (hangB : ∀ s ∈ B, 2*δ*s.len ≤ s.projLen (φ + Real.pi/2))
    (hlenA : η ≤ totalLen A) (hlenB : η ≤ totalLen B)
    (hsep : δ*η ≤ d*Real.sin δ-2*r) :
    let J := Icc (φ+Real.pi/2-δ) (φ+Real.pi/2+δ)
    (∫⁻ α in J, volume (unionProj A α ∪ unionProj B α)) +
      ENNReal.ofReal ((δ*η)^2/(d+2*r)) ≤
      (A.map (fun s => ∫⁻ α in J, ENNReal.ofReal (s.projLen α))).sum +
      (B.map (fun s => ∫⁻ α in J, ENNReal.ofReal (s.projLen α))).sum := by
  let l := φ+Real.pi/2-δ
  let u := φ+Real.pi/2+δ
  let q := c+d • dirVec φ
  have hD : 0 < d+2*r := by linarith
  have hproj (s : Seg) (h : 2*δ*s.len ≤ s.projLen (φ + Real.pi/2)) :
      0 ≤ δ*s.len ∧ ∀ α ∈ Icc l u, δ*s.len ≤ s.projLen α := by
    refine ⟨mul_nonneg hδ.le s.len_nonneg,?_⟩
    intro α hα
    have hdiff := shadow_variation s α (φ+Real.pi/2)
    change φ+Real.pi/2-δ ≤ α ∧ α ≤ φ+Real.pi/2+δ at hα
    have hangle : |α-(φ+Real.pi/2)| ≤ δ := abs_le.mpr ⟨by linarith [hα.1],by linarith [hα.2]⟩
    have hlen := mul_le_mul_of_nonneg_left hangle s.len_nonneg
    nlinarith
  have hdir (θ : ℝ) : proj θ (dirVec φ) = Real.cos (θ-φ) := by
    simp [proj,dirVec,Real.cos_sub] <;> ring
  have hcl : proj l q = proj l c + d*Real.sin δ := by
    rw [show q=c+d • dirVec φ by rfl,proj_add,proj_smul,hdir]
    simp [show l-φ=Real.pi/2-δ by dsimp [l]; ring, Real.cos_sub]
  have hcu : proj u q = proj u c - d*Real.sin δ := by
    rw [show q=c+d • dirVec φ by rfl,proj_add,proj_smul,hdir]
    simp [show u-φ=Real.pi/2+δ by dsimp [u]; ring,Real.cos_add,sub_eq_add_neg]
  have hcd : dist c q = d := by
    rw [dist_comm,dist_eq_norm]
    simp [q,norm_smul,Real.norm_eq_abs,abs_of_pos hd,norm_dirVec]
  have hgL : ∀ x ∈ Metric.closedBall c r, ∀ y ∈ Metric.closedBall q r,
      proj l x + δ*η ≤ proj l y := by
    intro x hx y hy
    have hx' := (abs_le.mp (projected_near l hx)).2
    have hy' := (abs_le.mp (projected_near l hy)).1
    linarith
  have hgU : ∀ x ∈ Metric.closedBall c r, ∀ y ∈ Metric.closedBall q r,
      proj u y + δ*η ≤ proj u x := by
    intro x hx y hy
    have hx' := (abs_le.mp (projected_near u hx)).1
    have hy' := (abs_le.mp (projected_near u hy)).2
    linarith
  have hdist : ∀ x ∈ Metric.closedBall c r, ∀ y ∈ Metric.closedBall q r, dist x y ≤ d+2*r := by
    intro x hx y hy
    have hxy := (dist_triangle x c y).trans (add_le_add_left (dist_triangle c q y) _)
    rw [hcd,dist_comm q y] at hxy
    linarith [Metric.mem_closedBall.mp hx,Metric.mem_closedBall.mp hy]
  have hlr : l ≤ u := by dsimp [l,u]; linarith
  have h := asymmetric_weighted_crossing_of_dist (w_A := fun s => δ*s.len)
    (w_B := fun s => δ*s.len) hlr (mul_nonneg hδ.le hη.le) hD hencA hencB
    (fun s hs => hproj s (hangA s hs)) (fun s hs => hproj s (hangB s hs)) hgL hgU hdist
  rw [scaled_list_lengths,scaled_list_lengths,
    min_eq_right (mul_le_mul_of_nonneg_left hlenA hδ.le),
    min_eq_right (mul_le_mul_of_nonneg_left hlenB hδ.le)] at h
  simpa only [pow_two] using h

/-- Horizontal-coordinate specialization of the oriented crossing inequality. -/
theorem facing_disks_saving (A B : List Seg) (c : Space 2)
    {r d δ η : ℝ} (hr : 0 ≤ r) (hd : 0 < d) (hδ : 0 < δ) (hη : 0 < η)
    (hencA : ∀ s ∈ A, s.toSet ⊆ Metric.closedBall c r)
    (hencB : ∀ s ∈ B, s.toSet ⊆ Metric.closedBall (c + mkE2 d 0) r)
    (hangA : ∀ s ∈ A, 2*δ*s.len ≤ |s.b 1-s.a 1|)
    (hangB : ∀ s ∈ B, 2*δ*s.len ≤ |s.b 1-s.a 1|)
    (hlenA : η ≤ totalLen A) (hlenB : η ≤ totalLen B)
    (hsep : δ*η ≤ d*Real.sin δ-2*r) :
    let J := Icc (Real.pi/2-δ) (Real.pi/2+δ)
    (∫⁻ α in J, volume (unionProj A α ∪ unionProj B α)) +
      ENNReal.ofReal ((δ*η)^2/(d+2*r)) ≤
      (A.map (fun s => ∫⁻ α in J, ENNReal.ofReal (s.projLen α))).sum +
      (B.map (fun s => ∫⁻ α in J, ENNReal.ofReal (s.projLen α))).sum := by
  have he : d • dirVec 0 = mkE2 d 0 := by
    ext i
    fin_cases i <;> simp [dirVec,PiLp.smul_apply]
  have hv (s : Seg) : s.projLen (0+Real.pi/2) = |s.b 1-s.a 1| := by simp [Seg.projLen,proj]
  simpa only [zero_add] using oriented_facing_disks_saving A B c 0 hr hd hδ hη hencA
    (he.symm ▸ hencB) (fun s hs => (hv s).symm ▸ hangA s hs)
    (fun s hs => (hv s).symm ▸ hangB s hs) hlenA hlenB hsep

/-- A reciprocal crossing in two separated disks forces a positive gap for
the *whole* opaque list, including an arbitrary remainder. -/
theorem facing_disks_list_gap {K : Set (Space 2)} (A B R : List Seg) (c : Space 2)
    {r d δ η : ℝ} (hr : 0 ≤ r) (hd : 0 < d) (hδ : 0 < δ) (hδπ : δ ≤ Real.pi/2) (hη : 0 < η)
    (hop : AlmostOpaque K (R++(A++B)) 0)
    (hencA : ∀ s ∈ A, s.toSet ⊆ Metric.closedBall c r)
    (hencB : ∀ s ∈ B, s.toSet ⊆ Metric.closedBall (c + mkE2 d 0) r)
    (hangA : ∀ s ∈ A, 2*δ*s.len ≤ |s.b 1-s.a 1|)
    (hangB : ∀ s ∈ B, 2*δ*s.len ≤ |s.b 1-s.a 1|)
    (hlenA : η ≤ totalLen A) (hlenB : η ≤ totalLen B)
    (hsep : δ*η ≤ d*Real.sin δ-2*r) :
    (∫⁻ α in Icc (0:ℝ) Real.pi, volume (proj α '' K)).toReal/2 +
      (δ*η)^2/(2*(d+2*r)) ≤ totalLen (R++(A++B)) := by
  let F := R++(A++B)
  let J := Icc (Real.pi/2-δ) (Real.pi/2+δ)
  let κ := (δ*η)^2/(d+2*r)
  have hκ : 0 ≤ κ := div_nonneg (sq_nonneg _) (by linarith)
  have hpair := facing_disks_saving A B c hr hd hδ hη hencA hencB hangA hangB hlenA hlenB hsep
  have hmatch := matching_interval_waste (I := J) (F_in := F) (F_rem := R)
    [(A,B)] (fun _ => κ) (by simp [hκ])
    (by intro α; simp [F,unionProj_append])
    (by simp [F,List.map_append,List.sum_append])
    (by simpa only [List.mem_singleton,forall_eq] using hpair)
  have hpk := ENNReal.ofReal_toReal_le (∫⁻ α in Icc (0:ℝ) Real.pi, volume (proj α '' K))
  have h := crofton_disjoint_intervals_waste (F_in := F) (F_out := []) (c_out := 0) hop
    (le_refl _) (le_refl _) (fun α => Set.subset_union_left)
    (by simp [F,totalLen]) hpk (by simp [unionProj_nil,totalLen])
    [(J,κ)] (by simp [J]) (by
      simp only [List.mem_singleton,forall_eq]
      exact fun x hx => ⟨by linarith [hx.1],by linarith [hx.2]⟩)
    (by simp) (by simp [hκ]) (by simpa using hmatch)
  simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero,sub_zero,
    mul_zero,totalLen] at h
  change _/2+_ ≤ totalLen F
  have he : (δ*η)^2/(2*(d+2*r)) = κ/2 := by dsimp [κ]; ring
  rw [he]
  change _ ≤ 2*totalLen F at h
  linarith

/-- High-angle pieces relative to an unoriented center line. -/
noncomputable def tiltedPieces (F : List Seg) (φ σ : ℝ) : List Seg :=
  F.filter (fun s => decide (σ ≤ |Real.sin (s.angle-φ)|))

private theorem sine_angle_separation (x y θ : ℝ) :
    |Real.sin (x-y)| ≤ |Real.sin (θ-x)| + |Real.sin (θ-y)| := by
  have he : x-y = (x-θ)+(θ-y) := by ring
  rw [he,Real.sin_add]
  calc
    _ ≤ |Real.sin (x-θ) * Real.cos (θ-y)| + |Real.cos (x-θ) * Real.sin (θ-y)| :=
      abs_add_le .. 
    _ ≤ |Real.sin (x-θ)| + |Real.sin (θ-y)| := by
      rw [abs_mul,abs_mul]
      exact add_le_add (mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _))
        (mul_le_of_le_one_left (abs_nonneg _) (Real.abs_cos_le_one _))
    _ = _ := by rw [← neg_sub θ x, Real.sin_neg, abs_neg]

private theorem two_tilted_lengths_cover (F : List Seg) {x y σ : ℝ}
    (hsep : 2*σ ≤ |Real.sin (x-y)|) :
    totalLen F ≤ totalLen (tiltedPieces F x σ) + totalLen (tiltedPieces F y σ) := by
  classical
  induction F with
  | nil => simp [totalLen,tiltedPieces]
  | cons s F ih =>
    have h := (hsep.trans (sine_angle_separation x y s.angle))
    have hgood : σ ≤ |Real.sin (s.angle-x)| ∨ σ ≤ |Real.sin (s.angle-y)| := by
      by_contra! hn
      linarith [hn.1,hn.2]
    have hnn := s.len_nonneg
    by_cases hx : σ ≤ |Real.sin (s.angle-x)| <;> by_cases hy : σ ≤ |Real.sin (s.angle-y)| <;>
      simp [tiltedPieces,totalLen,hx,hy] at ih ⊢ <;> first | linarith | tauto

private theorem four_vertices_have_reciprocal (P : Fin 4 → Fin 4 → Prop)
    (h : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → P i j ∨ P i k) :
    ∃ i j, i < j ∧ P i j ∧ P j i := by
  by_contra! hno
  have H01 := h (0:Fin 4) 1 2 (by decide) (by decide) (by decide)
  have H02 := h (0:Fin 4) 1 3 (by decide) (by decide) (by decide)
  have H03 := h (0:Fin 4) 2 3 (by decide) (by decide) (by decide)
  have H11 := h (1:Fin 4) 0 2 (by decide) (by decide) (by decide)
  have H12 := h (1:Fin 4) 0 3 (by decide) (by decide) (by decide)
  have H13 := h (1:Fin 4) 2 3 (by decide) (by decide) (by decide)
  have H21 := h (2:Fin 4) 0 1 (by decide) (by decide) (by decide)
  have H22 := h (2:Fin 4) 0 3 (by decide) (by decide) (by decide)
  have H23 := h (2:Fin 4) 1 3 (by decide) (by decide) (by decide)
  have H31 := h (3:Fin 4) 0 1 (by decide) (by decide) (by decide)
  have H32 := h (3:Fin 4) 0 2 (by decide) (by decide) (by decide)
  have H33 := h (3:Fin 4) 1 2 (by decide) (by decide) (by decide)
  have E01 := hno (0:Fin 4) 1 (by decide)
  have E02 := hno (0:Fin 4) 2 (by decide)
  have E03 := hno (0:Fin 4) 3 (by decide)
  have E12 := hno (1:Fin 4) 2 (by decide)
  have E13 := hno (1:Fin 4) 3 (by decide)
  have E23 := hno (2:Fin 4) 3 (by decide)
  tauto

/-- Four regions of barrier mass greater than 2η force a reciprocal pair
of regions, each containing more than η of nonparallel pieces. Incidence
separation is measured by actual angles at a region. -/
theorem four_contact_tilted_pair (F : Fin 4 → List Seg) (φ : Fin 4 → Fin 4 → ℝ)
    {σ η : ℝ} (hmass : ∀ i, 2*η < totalLen (F i))
    (hsep : ∀ i j k, i ≠ j → i ≠ k → j ≠ k →
      2*σ ≤ |Real.sin (φ i j-φ i k)|) :
    ∃ i j, i < j ∧ η < totalLen (tiltedPieces (F i) (φ i j) σ) ∧
      η < totalLen (tiltedPieces (F j) (φ j i) σ) := by
  apply four_vertices_have_reciprocal
  intro i j k hij hik hjk
  have hlen := two_tilted_lengths_cover (F i) (hsep i j k hij hik hjk)
  by_contra! hbad
  linarith [hmass i,hbad.1,hbad.2]

end OpaqueSets
