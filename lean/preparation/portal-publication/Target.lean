import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.RingTheory.PowerSeries.Basic

def HardinA206981.Forbidden (x y z : Bool) : Prop :=
  (x = false ∧ y = true ∧ z = false) ∨
    (x = true ∧ y = false ∧ z = true)

def HardinA206981.StraightTriple {n : ℕ} (p q r : Fin n × Fin 2) : Prop :=
  ∃ dr dc : ℤ,
    ((dr = 0 ∧ dc = 1) ∨ (dr = 1 ∧ dc = 0) ∨
      (dr = 1 ∧ dc = 1) ∨ (dr = 1 ∧ dc = -1)) ∧
    (q.1.val : ℤ) = (p.1.val : ℤ) + dr ∧
    (r.1.val : ℤ) = (q.1.val : ℤ) + dr ∧
    (q.2.val : ℤ) = (p.2.val : ℤ) + dc ∧
    (r.2.val : ℤ) = (q.2.val : ℤ) + dc

def HardinA206981.Avoids {n : ℕ} (A : Fin n → Fin 2 → Bool) : Prop :=
  ∀ p q r : Fin n × Fin 2, HardinA206981.StraightTriple p q r →
    ¬ HardinA206981.Forbidden (A p.1 p.2) (A q.1 q.2) (A r.1 r.2)

noncomputable def HardinA206981.a (n : ℕ) : ℕ :=
  Nat.card {A : Fin n → Fin 2 → Bool // HardinA206981.Avoids A}

noncomputable def HardinA206981.gf : PowerSeries ℤ :=
  PowerSeries.mk fun n : ℕ => if n = 0 then 0 else (HardinA206981.a n : ℤ)

open PowerSeries

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 4 ≤ n →
    (HardinA206981.a n : ℤ) =
      2 * (HardinA206981.a (n - 1) : ℤ) + 2 * (HardinA206981.a (n - 2) : ℤ) -
        (HardinA206981.a (n - 3) : ℤ)) ∧
  HardinA206981.gf * (1 - 2 * X - 2 * X ^ 2 + X ^ 3) = 4 * X + 8 * X ^ 2 - 4 * X ^ 3
