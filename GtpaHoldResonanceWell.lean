/-
  GtpaHoldResonanceWell.lean -- GTPA v2.2.1 (published 2026-10-14, 10.5281/zenodo.23374852,
  research tag gtpa-v2.2.1, gtpa-v2/GTPA-v2.md): four statements the consumers of the theory
  cite, at level 1.

  Proved, under the text's hypotheses:
    (1) Result 2.7 (CT-01 (a)). With `B = I`, the control that holds `q̄` against the noiseless
        drift `(A − G)∇J` is `u_hold = (G − A)∇J(q̄)`; its product with `∇J` is `⟨∇J, G∇J⟩`
        whatever the antisymmetric `A`; if `G ≻ 0` it vanishes iff `∇J(q̄) = 0`; so every cost
        that is zero at `u = 0` and positive elsewhere is zero exactly at the critical points.
          hold_balances, antisymm_quad_zero, hold_dot_grad, hold_zero_iff, hold_cost_zero_iff
    (2) Model 4.1, first bullet (CT-01 (b)). With the cost `½⟨u, G⁻¹u⟩` and `G` constant `≻ 0`,
        holding costs `½⟨∇J, G∇J⟩ + ½⟨A∇J, G⁻¹A∇J⟩`.                         hold_cost_inv
    (3) Model 4.3, frequency response (B-08 (a)). For `m ẍ + c ẋ + k x = F e^{iωt}` with
        `m, k > 0`, `c ≥ 0`, `ω > 0`, the ratio of the input to the response of the rate,
        `(k − mω² + icω)/(iω)`, has squared modulus `c² + (mω − k/ω)²`; its modulus is at
        least `c`, equal to `c` iff `mω² = k`, and the least value `c` is attained at
        `ω = √(k/m)`; it is `0` iff `c = 0`.
          normSq_ratio, ratio_norm_ge, ratio_norm_eq_iff, ratio_norm_at_own_frequency
    (4) Model 4.5, noiseless bullet (AB-5 (d)). For every `C¹` path `q` of `q̇ = −J'(q) + u` on
        `[0, T]` and every `C¹` landscape `J` on `ℝ`, `∫_0^T u² ≥ 4(J(q(T)) − J(q(0)))`; hence
        the effort `λ_effort ∫|u|²` of a path from `q*` to `q_s` is at least `4λ_effort ΔJ`.
        It holds for every path and every `J`, so it is stronger than the bullet, which states
        it on the declared well.                       effort_ge_four_rise, effort_ge_barrier
  Not formalised: the infimum over all paths and durations (`4λ_effort ΔJ`, not attained);
  the noisy bullets of Model 4.5; the redesign comparison of Model 4.1 (it uses expectations).

  Representation (text -> Lean): `R^n -> Fin n → ℝ`; `A, G -> Matrix (Fin n) (Fin n) ℝ` with
  `Aᵀ = −A` and `G.PosDef` (over ℝ: symmetric and positive definite); `∇J(q̄) -> g : Fin n → ℝ`
  (only its value at `q̄` enters (1) and (2)); `⟨x, y⟩ -> x ⬝ᵥ y`; `M x -> M *ᵥ x`;
  `G⁻¹ ->` mathlib's `Matrix.inv`; in (3) `i -> Complex.I`; in (4) `J' ->` a continuous
  derivative of `J`, `q' ->` a continuous derivative of `q`, `u := q' + J'∘q`.

  Toolchain: leanprover/lean4:v4.32.0-rc1; mathlib rev 360da6fa66c1273b76b6b2d8c5666fd5ac2e3b56
  (the pinned project ~/leanwork/lanec, prebuilt oleans; nothing built or downloaded).
  Compiled as one file from that project: `lake env lean -M 8000 -j 2 <path>`. Result,
  2026-10-26: exit 0, no errors, no warnings, no sorry; 13 theorems, each depending only on
  [propext, Classical.choice, Quot.sound] (output recorded at the end). Not in verify.py's
  CANONICAL list nor in any build target; it binds nothing between MATH and GTPA.
-/
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Analysis.Complex.Norm
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

noncomputable section

open Matrix

namespace GtpaHoldResonanceWell

variable {n : ℕ}

/-! ### (1) Result 2.7: holding a point -/

/-- `⟨v, A v⟩ = 0` for an antisymmetric `A`. -/
theorem antisymm_quad_zero (A : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = -A) (v : Fin n → ℝ) :
    v ⬝ᵥ (A *ᵥ v) = 0 := by
  have h := dotProduct_transpose_mulVec A v v
  rw [hA, neg_mulVec, dotProduct_neg] at h
  linarith

/-- The holding control cancels the noiseless drift: `(A − G)∇J + (G − A)∇J = 0`. -/
theorem hold_balances (A G : Matrix (Fin n) (Fin n) ℝ) (g : Fin n → ℝ) :
    (A - G) *ᵥ g + (G - A) *ᵥ g = 0 := by
  rw [← add_mulVec]
  have h : (A - G) + (G - A) = 0 := by abel
  rw [h, zero_mulVec]

/-- `⟨∇J, u_hold⟩ = ⟨∇J, G∇J⟩`, whatever the antisymmetric `A`. -/
theorem hold_dot_grad (A G : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = -A) (g : Fin n → ℝ) :
    g ⬝ᵥ ((G - A) *ᵥ g) = g ⬝ᵥ (G *ᵥ g) := by
  rw [sub_mulVec, dotProduct_sub, antisymm_quad_zero A hA g, sub_zero]

/-- With `G ≻ 0`, `u_hold = 0` iff `∇J(q̄) = 0`. -/
theorem hold_zero_iff (A G : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = -A) (hG : G.PosDef)
    (g : Fin n → ℝ) : (G - A) *ᵥ g = 0 ↔ g = 0 := by
  constructor
  · intro h
    by_contra hg
    have hpos := hG.dotProduct_mulVec_pos hg
    rw [star_trivial] at hpos
    have h2 := hold_dot_grad A G hA g
    rw [h, dotProduct_zero] at h2
    linarith
  · intro h
    rw [h, mulVec_zero]

/-- With `G ≻ 0`, every cost that is `0` at `u = 0` and positive elsewhere is `0` at the
holding control exactly where `∇J(q̄) = 0`. -/
theorem hold_cost_zero_iff (A G : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = -A) (hG : G.PosDef)
    (c : (Fin n → ℝ) → ℝ) (hc0 : c 0 = 0) (hcpos : ∀ u, u ≠ 0 → 0 < c u) (g : Fin n → ℝ) :
    c ((G - A) *ᵥ g) = 0 ↔ g = 0 := by
  constructor
  · intro h
    by_contra hg
    have hne : (G - A) *ᵥ g ≠ 0 := fun h0 => hg ((hold_zero_iff A G hA hG g).mp h0)
    have := hcpos _ hne
    linarith
  · intro h
    rw [(hold_zero_iff A G hA hG g).mpr h, hc0]

/-! ### (2) Model 4.1, first bullet: the cost `½⟨u, G⁻¹u⟩` of holding -/

/-- `⟨u, Bᵀ w⟩ = ⟨B u, w⟩`. -/
theorem dot_transpose_mulVec (B : Matrix (Fin n) (Fin n) ℝ) (u w : Fin n → ℝ) :
    u ⬝ᵥ (Bᵀ *ᵥ w) = (B *ᵥ u) ⬝ᵥ w := by
  rw [dotProduct_mulVec, vecMul_transpose]

/-- Model 4.1 (CT-01 (b)): with `G` constant and `≻ 0`, holding `q̄` at the cost
`½⟨u, G⁻¹u⟩` costs `½⟨∇J, G∇J⟩ + ½⟨A∇J, G⁻¹A∇J⟩`. -/
theorem hold_cost_inv (A G : Matrix (Fin n) (Fin n) ℝ) (hA : Aᵀ = -A) (hG : G.PosDef)
    (g : Fin n → ℝ) :
    1 / 2 * (((G - A) *ᵥ g) ⬝ᵥ (G⁻¹ *ᵥ ((G - A) *ᵥ g)))
      = 1 / 2 * (g ⬝ᵥ (G *ᵥ g)) + 1 / 2 * ((A *ᵥ g) ⬝ᵥ (G⁻¹ *ᵥ (A *ᵥ g))) := by
  have hdet := (isUnit_iff_isUnit_det G).mp hG.isUnit
  have hGt : Gᵀ = G := (isHermitian_iff_isSymm.mp hG.isHermitian).eq
  have hinv : G⁻¹ *ᵥ (G *ᵥ g) = g := by
    rw [mulVec_mulVec, nonsing_inv_mul G hdet, one_mulVec]
  have hcross : (G *ᵥ g) ⬝ᵥ (G⁻¹ *ᵥ (A *ᵥ g)) = 0 := by
    rw [← dot_transpose_mulVec G g, hGt, mulVec_mulVec, mul_nonsing_inv G hdet, one_mulVec,
      antisymm_quad_zero A hA g]
  have hag : (A *ᵥ g) ⬝ᵥ g = 0 := by
    rw [dotProduct_comm, antisymm_quad_zero A hA g]
  rw [sub_mulVec, mulVec_sub, hinv, sub_dotProduct, dotProduct_sub, dotProduct_sub, hcross, hag,
    dotProduct_comm (G *ᵥ g) g]
  ring

/-! ### (3) Model 4.3, B-08 (a): the least force per unit of rate response -/

/-- The ratio of the input `F e^{iωt}` to the response `iωX e^{iωt}` of the rate, for
`m ẍ + c ẋ + k x = F e^{iωt}`: `(k − mω² + icω)/(iω)`. -/
def ratio (m c k ω : ℝ) : ℂ :=
  (((k - m * ω ^ 2 : ℝ) : ℂ) + ((c * ω : ℝ) : ℂ) * Complex.I) / ((ω : ℂ) * Complex.I)

/-- Its squared modulus is `c² + (mω − k/ω)²`. -/
theorem normSq_ratio (m c k ω : ℝ) (hω : ω ≠ 0) :
    Complex.normSq (ratio m c k ω) = c ^ 2 + (m * ω - k / ω) ^ 2 := by
  rw [ratio, Complex.normSq_div, Complex.normSq_add_mul_I, Complex.normSq_mul,
    Complex.normSq_ofReal, Complex.normSq_I]
  field_simp
  ring

/-- Its modulus is at least the damping `c`, for every `ω > 0` (no sign is needed on `m`, `k`
or `c` for this bound). -/
theorem ratio_norm_ge (m c k ω : ℝ) (hω : 0 < ω) : c ≤ ‖ratio m c k ω‖ := by
  have h := normSq_ratio m c k ω hω.ne'
  rw [Complex.normSq_eq_norm_sq] at h
  have hn : 0 ≤ ‖ratio m c k ω‖ := norm_nonneg _
  nlinarith [sq_nonneg (m * ω - k / ω)]

/-- It equals `c` iff `mω² = k`, the mode's own frequency. -/
theorem ratio_norm_eq_iff (m c k ω : ℝ) (hc : 0 ≤ c) (hω : 0 < ω) :
    ‖ratio m c k ω‖ = c ↔ m * ω ^ 2 = k := by
  have h := normSq_ratio m c k ω hω.ne'
  rw [Complex.normSq_eq_norm_sq] at h
  have hn : 0 ≤ ‖ratio m c k ω‖ := norm_nonneg _
  have key : m * ω - k / ω = 0 ↔ m * ω ^ 2 = k := by
    constructor
    · intro h0
      have : m * ω = k / ω := by linarith
      field_simp at this
      linarith
    · intro h0
      rw [← h0]
      field_simp
      ring
  constructor
  · intro he
    rw [he] at h
    have hsq : (m * ω - k / ω) ^ 2 = 0 := by linarith
    exact key.mp (pow_eq_zero_iff (by norm_num) |>.mp hsq)
  · intro he
    have hz : m * ω - k / ω = 0 := key.mpr he
    rw [hz] at h
    have h2 : ‖ratio m c k ω‖ ^ 2 = c ^ 2 := by linarith
    nlinarith [sq_nonneg (‖ratio m c k ω‖ - c), sq_nonneg (‖ratio m c k ω‖ + c)]

/-- The least value `c` is attained at `ω = √(k/m)`; it is `0` iff there is no damping. -/
theorem ratio_norm_at_own_frequency (m c k : ℝ) (hm : 0 < m) (hk : 0 < k) (hc : 0 ≤ c) :
    ‖ratio m c k (Real.sqrt (k / m))‖ = c ∧ (c = 0 ↔ ‖ratio m c k (Real.sqrt (k / m))‖ = 0) := by
  have hω : 0 < Real.sqrt (k / m) := Real.sqrt_pos.mpr (div_pos hk hm)
  have hown : m * Real.sqrt (k / m) ^ 2 = k := by
    rw [Real.sq_sqrt (div_pos hk hm).le]
    field_simp
  have h1 := (ratio_norm_eq_iff m c k (Real.sqrt (k / m)) hc hω).mpr hown
  exact ⟨h1, by rw [h1]⟩

/-! ### (4) Model 4.5, noiseless bullet (AB-5 (d)): the effort to climb -/

/-- For `q̇ = −J'(q) + u`, i.e. `u = q̇ + J'(q)`, along any `C¹` path on `[0, T]`:
`∫_0^T u² ≥ 4 (J(q(T)) − J(q(0)))`. -/
theorem effort_ge_four_rise (J J' q q' : ℝ → ℝ) (T : ℝ) (hT : 0 ≤ T)
    (hJ : ∀ x, HasDerivAt J (J' x) x) (hJ'c : Continuous J')
    (hq : ∀ t, HasDerivAt q (q' t) t) (hq'c : Continuous q') :
    4 * (J (q T) - J (q 0)) ≤ ∫ t in (0 : ℝ)..T, (q' t + J' (q t)) ^ 2 := by
  have hqc : Continuous q := continuous_iff_continuousAt.mpr fun t => (hq t).continuousAt
  have hcomp : ∀ t, HasDerivAt (fun s => J (q s)) (J' (q t) * q' t) t :=
    fun t => (hJ (q t)).comp t (hq t)
  have hc1 : Continuous fun t => J' (q t) * q' t := (hJ'c.comp hqc).mul hq'c
  have hc2 : Continuous fun t => (q' t + J' (q t)) ^ 2 := (hq'c.add (hJ'c.comp hqc)).pow 2
  have hint : ∫ t in (0 : ℝ)..T, J' (q t) * q' t = J (q T) - J (q 0) :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hcomp t)
      (hc1.intervalIntegrable 0 T)
  have hle : ∀ t ∈ Set.Icc (0 : ℝ) T, 4 * (J' (q t) * q' t) ≤ (q' t + J' (q t)) ^ 2 :=
    fun t _ => by nlinarith [sq_nonneg (q' t - J' (q t))]
  calc 4 * (J (q T) - J (q 0)) = ∫ t in (0 : ℝ)..T, 4 * (J' (q t) * q' t) := by
        rw [intervalIntegral.integral_const_mul, hint]
    _ ≤ ∫ t in (0 : ℝ)..T, (q' t + J' (q t)) ^ 2 :=
        intervalIntegral.integral_mono_on hT ((continuous_const.mul hc1).intervalIntegrable 0 T)
          (hc2.intervalIntegrable 0 T) hle

/-- Model 4.5: a path from `q*` to `q_s` has effort `λ_effort ∫ u² ≥ 4 λ_effort ΔJ`,
`ΔJ := J(q_s) − J(q*)`. -/
theorem effort_ge_barrier (J J' q q' : ℝ → ℝ) (T lam qstar qs : ℝ) (hT : 0 ≤ T) (hlam : 0 ≤ lam)
    (hJ : ∀ x, HasDerivAt J (J' x) x) (hJ'c : Continuous J')
    (hq : ∀ t, HasDerivAt q (q' t) t) (hq'c : Continuous q') (h0 : q 0 = qstar) (hT' : q T = qs) :
    4 * lam * (J qs - J qstar) ≤ lam * ∫ t in (0 : ℝ)..T, (q' t + J' (q t)) ^ 2 := by
  have h := effort_ge_four_rise J J' q q' T hT hJ hJ'c hq hq'c
  rw [h0, hT'] at h
  nlinarith

end GtpaHoldResonanceWell

end

/-! ### Axiom audit -/

#print axioms GtpaHoldResonanceWell.antisymm_quad_zero
#print axioms GtpaHoldResonanceWell.hold_balances
#print axioms GtpaHoldResonanceWell.hold_dot_grad
#print axioms GtpaHoldResonanceWell.hold_zero_iff
#print axioms GtpaHoldResonanceWell.hold_cost_zero_iff
#print axioms GtpaHoldResonanceWell.dot_transpose_mulVec
#print axioms GtpaHoldResonanceWell.hold_cost_inv
#print axioms GtpaHoldResonanceWell.normSq_ratio
#print axioms GtpaHoldResonanceWell.ratio_norm_ge
#print axioms GtpaHoldResonanceWell.ratio_norm_eq_iff
#print axioms GtpaHoldResonanceWell.ratio_norm_at_own_frequency
#print axioms GtpaHoldResonanceWell.effort_ge_four_rise
#print axioms GtpaHoldResonanceWell.effort_ge_barrier

/-
  Recorded output of the #print axioms lines above (2026-10-26; lean v4.32.0-rc1,
  mathlib 360da6fa; `lake env lean -M 8000 -j 2`, exit 0; no other output):
'GtpaHoldResonanceWell.antisymm_quad_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.hold_balances' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.hold_dot_grad' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.hold_zero_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.hold_cost_zero_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.dot_transpose_mulVec' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.hold_cost_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.normSq_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.ratio_norm_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.ratio_norm_eq_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.ratio_norm_at_own_frequency' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.effort_ge_four_rise' depends on axioms: [propext, Classical.choice, Quot.sound]
'GtpaHoldResonanceWell.effort_ge_barrier' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
