import Mathlib

open Matrix MeasureTheory
open scoped BigOperators

/-- The single-mode Fock space with photon-number basis indexed by `ℕ`. -/
noncomputable abbrev TransmissivityBeta.FockSpace := lp (fun _ : ℕ => ℂ) 2

noncomputable def TransmissivityBeta.basis (n : ℕ) : TransmissivityBeta.FockSpace :=
  lp.single 2 n 1

/-- The mean photon number of a probe supported in levels `0` through `N`. -/
noncomputable def TransmissivityBeta.meanPhoton {N : ℕ} (ψ : Fin (N + 1) → ℂ) : ℝ :=
  ∑ n, (n.val : ℝ) * Complex.normSq (ψ n)

/-- The pure-loss Kraus matrix for the loss of `l` photons with loss probability `f`. -/
noncomputable def TransmissivityBeta.lossKraus {N : ℕ} (l : Fin (N + 1)) (f : ℝ) :
    Matrix (Fin (N + 1)) (Fin (N + 1)) ℂ :=
  Matrix.of fun r c =>
    if r.val + l.val = c.val then
      if l.val ≤ c.val then
        Complex.ofReal
          (Real.sqrt (Nat.choose c.val l.val) *
            (Real.sqrt (1 - f)) ^ (c.val - l.val) * (Real.sqrt f) ^ l.val)
      else 0
    else 0

/-- The output density of Eq. (11), expressed on its Fock subspace. -/
noncomputable def TransmissivityBeta.outputState {N : ℕ} (τ : ℝ) (ψ : Fin (N + 1) → ℂ) :
    Matrix (Fin (N + 1)) (Fin (N + 1)) ℂ :=
  ∑ l, TransmissivityBeta.lossKraus l (1 - τ) * vecMulVec ψ (star ψ) *
    (TransmissivityBeta.lossKraus l (1 - τ))ᴴ

/-- The beta density of Eq. (16). -/
noncomputable def TransmissivityBeta.density (α β τ : ℝ) : ℝ :=
  τ ^ (α - 1) * (1 - τ) ^ (β - 1) /
    (Real.Gamma α * Real.Gamma β / Real.Gamma (α + β))

/-- The trace risk of Eq. (2) with an estimator on the full Fock space. -/
noncomputable def TransmissivityBeta.risk {N : ℕ} (α β : ℝ) (ψ : Fin (N + 1) → ℂ)
    (H : TransmissivityBeta.FockSpace →L[ℂ] TransmissivityBeta.FockSpace) : ℝ :=
  ∫ τ in (0 : ℝ)..1, TransmissivityBeta.density α β τ *
    (∑ i, ∑ j, TransmissivityBeta.outputState τ ψ i j *
      inner ℂ (TransmissivityBeta.basis j)
        (((H - τ • 1) * (H - τ • 1)) (TransmissivityBeta.basis i))).re

/-- The Bayesian minimum mean square error of Eq. (7), as an infimum. -/
noncomputable def TransmissivityBeta.mmse {N : ℕ} (α β : ℝ) (ψ : Fin (N + 1) → ℂ) : ℝ :=
  sInf {r : ℝ | ∃ H : TransmissivityBeta.FockSpace →L[ℂ] TransmissivityBeta.FockSpace,
    IsSelfAdjoint H ∧ r = TransmissivityBeta.risk α β ψ H}

/-- The probe of Eqs. (27)–(29) with the phase rotation of Eq. (33). -/
noncomputable def TransmissivityBeta.inBetween (nbar φ : ℝ) : Fin (⌈nbar⌉₊ + 1) → ℂ :=
  let c := Real.sqrt (1 - (⌈nbar⌉₊ : ℝ) + nbar)
  let a := Real.sqrt (1 - c ^ 2)
  fun n => Complex.exp (Complex.I * ((φ * n.val : ℝ) : ℂ)) *
    (if n.val = ⌈nbar⌉₊ - 1 then (a : ℂ)
      else if n.val = ⌈nbar⌉₊ then (c : ℂ) else 0)

/-- The beta-prior optimality conjecture of Zhou, Bash, Guha and Gagatsos, §§VI–VII. -/
def wishpool_target_prop : Prop :=
  ∀ (α β nbar : ℝ), 0 < α → 0 < β → 0 < nbar →
    ∀ (N : ℕ) (ψ : Fin (N + 1) → ℂ),
      ‖WithLp.toLp 2 ψ‖ = 1 → TransmissivityBeta.meanPhoton ψ = nbar →
      ∃ φ : ℝ,
        TransmissivityBeta.mmse α β (TransmissivityBeta.inBetween nbar φ) ≤
          TransmissivityBeta.mmse α β ψ
