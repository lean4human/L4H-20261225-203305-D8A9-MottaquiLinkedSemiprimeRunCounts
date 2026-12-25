import Mathlib.Data.Nat.Prime.Basic
import Mathlib.SetTheory.Cardinal.Finite

def mkSemiprime (n : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ n = p * q

def mkRun (r : ℕ) : Prop :=
  mkSemiprime (r ^ 2) ∧ mkSemiprime (r ^ 2 + 1) ∧ mkSemiprime (r ^ 2 + 2)

def mkLink (r : ℕ) : Prop :=
  r.Prime ∧ mkRun r ∧ ∃ s : ℕ, 3 * s = r ^ 2 + 2 ∧ mkRun s

noncomputable def mkCount (k : ℕ) : ℕ := Nat.card {r : ℕ // r < 10 ^ k ∧ mkLink r}

def mkLonger (r : ℕ) : Prop :=
  mkLink r ∧ ∃ s : ℕ, 3 * s = r ^ 2 + 2 ∧ mkLink s

def mkPrinted : List ℕ :=
  [4021,6829,9151,104851,376759,474319,659231,1473569,1495631,1862381,
   2468789,2825759,2841851,2932271,3043379,3228829,3791069,4802599,
   4982209,5916179,5975441,6206839,6360191,6549901,6613031,6851791,
   7075259,7105159,7310899,7685729]

def wishpool_target_prop : Prop :=
  (∀ r : ℕ, r ≤ 7685729 → (mkLink r ↔ r ∈ mkPrinted)) ∧
  mkCount 4 = 3 ∧ mkCount 5 = 3 ∧ mkCount 6 = 7 ∧ mkCount 7 = 36 ∧
  mkCount 8 = 122 ∧ mkCount 9 = 592 ∧ mkCount 10 = 3339 ∧
  (∀ r : ℕ, r < 10 ^ 10 →
    (mkLonger r ↔ r ∈ [449014681,7470588989,8105477599,8888912701])) ∧
  ∀ r s : ℕ, r < 10 ^ 10 → mkLonger r → 3 * s = r ^ 2 + 2 → ¬ mkLonger s
