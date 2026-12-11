import Mathlib

def wishpool_target_prop : Prop :=
  let V := Fin 8 → ZMod 2
  ∃ (F : V → V) (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] V),
    let walsh : V → V → ℤ := fun b a =>
      Finset.univ.sum (fun x : V =>
        if Finset.univ.sum (fun j : Fin 8 => b j * F x j + a j * x j) = 0
        then (1 : ℤ) else -1)
    let hasAmplitude : V → ℕ → Prop := fun b m =>
      (∀ a : V, Int.natAbs (walsh b a) ≤ m) ∧
        (∃ a : V, Int.natAbs (walsh b a) = m)
    (∀ x y : V, B x y = F (x + y) + F x + F y + F 0) ∧
    (∀ a z : V, a ≠ 0 →
      (Finset.univ.filter (fun x : V => F (x + a) + F x = z)).card ≤ 2) ∧
    (∀ b : V, b ≠ 0 →
      hasAmplitude b 16 ∨ hasAmplitude b 32 ∨ hasAmplitude b 64) ∧
    Set.ncard {b : V | b ≠ 0 ∧ hasAmplitude b 16} = 222 ∧
    Set.ncard {b : V | b ≠ 0 ∧ hasAmplitude b 32} = 20 ∧
    Set.ncard {b : V | b ≠ 0 ∧ hasAmplitude b 64} = 13
