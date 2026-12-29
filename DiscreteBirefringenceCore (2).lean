import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace DiscreteScaleDuality

/-- Minimal 3-smooth closure pivot N = 2^4 * 3^3 = 432 -/
def pivotN : ℕ := 2^4 * 3^3

theorem pivotN_eq : pivotN = 432 := by
  unfold pivotN
  norm_num

/-- Divisor-pairing reciprocal involution J_N(d) = N / d -/
def J_inv (N d : ℕ) : ℕ := N / d

theorem J_inv_involutive {d : ℕ} (hd : d ∣ pivotN) :
    J_inv pivotN (J_inv pivotN d) = d := by
  unfold J_inv
  exact Nat.div_div_self hd (by unfold pivotN; norm_num)

/-- 3-smooth lattice elements parameterized by integer exponents (a, b) -/
def lambdaScale (a b : ℤ) : ℚ := (2 : ℚ)^a * (3 : ℚ)^b

theorem lambdaScale_mul (a₁ b₁ a₂ b₂ : ℤ) :
    lambdaScale a₁ b₁ * lambdaScale a₂ b₂ = lambdaScale (a₁ + a₂) (b₁ + b₂) := by
  unfold lambdaScale
  rw [zpow_add₀ (by norm_num), zpow_add₀ (by norm_num)]
  ring

theorem lambdaScale_inv (a b : ℤ) :
    (lambdaScale a b)⁻¹ = lambdaScale (-a) (-b) := by
  unfold lambdaScale
  rw [mul_inv, ← zpow_neg, ← zpow_neg]

/-- Binary-ternary 12-octave monodromy defect: 3^12 / 2^19 - 1 -/
def deltaMono : ℚ := (3^12 : ℚ) / (2^19 : ℚ) - 1

theorem deltaMono_exact : deltaMono = 7153 / 524288 := by
  unfold deltaMono
  norm_num

theorem deltaMono_pos : 0 < deltaMono := by
  rw [deltaMono_exact]
  norm_num

theorem deltaMono_upper_bound : deltaMono < 14 / 1000 := by
  rw [deltaMono_exact]
  norm_num

/-- Effective geometric birefringence angle per half-cycle normalization (rad) -/
def betaCharacteristic : ℚ := deltaMono / 3

theorem betaCharacteristic_bounds :
    (45 / 10000 : ℚ) < betaCharacteristic ∧ betaCharacteristic < (46 / 10000 : ℚ) := by
  unfold betaCharacteristic
  rw [deltaMono_exact]
  constructor <;> norm_num

end DiscreteScaleDuality
