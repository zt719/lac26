import Proofs.Lang
import Proofs.Autom
import Proofs.Kleene
import Proofs.RE
import Proofs.CFG

open Lang
open Examples
open SigmaABC
open Dfa
open Nfa
open Re
open RE
open Kleene
open Cfg
open Sum

/-
TODO :
. More on pumping lemma
. CFG (grammar + language)
. Exercise!
-/

#check List.count

abbrev l₁ : Lang SigmaBin := { w | List.count 0 w ≥ List.count 1 w }

#eval List.count 0 [ 1 , 0 , 1 , 0 ]
#eval [ 1 , 0 , 1 , 0 , 1 ] ∈ l₁

/-
Assume l₁ is regular, then we take p and construct
w₁ = 0^p ++ 1^p, |w₁| = 2p ≥ p

let w₁ = x ++ y ++ z, such that |x ++ y| ≤ p and |y| > 0.

we pump down by setting k = 0, then w₂ = x ++ z,
then count 0 w₂ ≤ p, but count 1 w₂ = p

w₂ ∉ l₁, so contradition
-/

#eval List.replicate 3 a

abbrev l₂ : Lang SigmaBin :=
  { w | ∃ n : ℕ , IsSquare n ∧ w = List.replicate n 1 }
/- l₂ = { [] , 1 , 1111 , 111111111 , ... } -/

/-
Assume l₂ is regular, then take p and construct
w₁ = 1^p². Check w₁ ∈ l₂ and |w₁| ≥ p.

Let w₁ = xyz, such that |xy| ≤ p and |y| > 0

We pump up by setting k = 2, construct w₂ = xyyz.

p²
  = |xyyz|
  < |xyyz|
  < p² + p   (by |xy| ≤ p , |y| < p)
  < p² + 2p + 1
  = (p+1)²

so w₂ ∉ l₂, contradiction
-/

-- 0^n ++ 1^n
/-
E → []
E → 0E1
-/

/-
E → 0E1 → 00E11 → 000E111 → 000111
-/

inductive NT₁ : Type
| E
deriving Fintype, DecidableEq
open NT₁

abbrev cfg₁ : CFG SigmaBin :=
{ NT := NT₁
  S := E
  P := { (E, [] ),
         (E, [ inr 0 , inl E , inr 1 ]) }
}
