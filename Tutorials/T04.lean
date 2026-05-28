import Proofs.Lang
import Proofs.Autom
import Proofs.Kleene
import Proofs.RE

open Lang
open Examples
open SigmaABC
open Dfa
open Nfa

open Re
open RE

open Kleene

/-
TODO :
. RE → NFA
. Pumping lemma
. Exercise!
-/

def r₁ : RE SigmaABC := (sym a)★ + (sym b)★

def nfa_r₁ : NFA SigmaABC
:= { Q := Fin 2
     S := { 0 , 1 }
     F := { 0 , 1 }
     δ := λ | 0 , a => { 0 }
            | 1 , b => { 1 }
            | _ , _ => {}
}

-- Exercise : Find the language and build NFA of (a+bc+aφb*)*(ε+ca)

/- Pumping Lemma -/
-- for all regular language L, it exists a pumping length p : ℕ
-- such that for all w ∈ L, if |w| ≥ p, then it exists a
-- splitting into (x ++ y ++ z), such that
-- (1) |xy| ≤ p
-- (2) |y| ≠ 0
-- (3) you can pump y n times

-- Proof:
-- if L is finite (for example L = { w1 , w2 , w3 }),
-- then we just fix p = |wₙ|, where wₙ is the longest word.
-- if L is inifinite (for example L = { a^n ++ b^m | ... }),
-- then ther must be a 'loop' in the automata, ...

-- Use Pumping lemma to negate the irregualrity.
-- l₁ = { a^n ++ b^n | n ∈ ℕ}

/-
1. Assume l : Lang Sigma is regular, then such p exists (p is fixed)

2. Construct ONE word:
  here we cosntruct w₁ = a^p ++ b^p ∈ l
  also check |w₁| = 2p ≥ p

3. Construct ALL possible splitting:
  here we use VARIABLE i , j : ℕ and split
  w₁ = x^i ++ y^j ++ z^(2p - i - j)
  such that j ≠ 0 and i + j ≤ p

4. Construct ONE k and try to pump y k-times:
  here we choose k = 0, then we obtain new candidate
  w₂ = x^i ++ z^(2p - i - j)

5. Check if the new word is still in l:
  here because y consists only 'a's and |y| ≠ 0
  so the number of a is less than the number of b
  therefore w₂ ∉ l

6. Constradiction, therefore l is not regular
-/

-- Exercise : { a^n ++ b^m | n , m ∈ ℕ , n > m }
