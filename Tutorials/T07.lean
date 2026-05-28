import Proofs.Lang
import Mathlib.Tactic.DeriveFintype

open Lang
variable (Sigma : Type)[Alphabet Sigma]

namespace pda
structure PDA : Type 1 where
  Q : Type -- states
  [alphQ : Alphabet Q]
  Γ : Type -- Stack alphabet
  [alphΓ : Alphabet Γ]
  s : Q -- initial state
  z₀ : Γ -- initial stack state
  F : Finset Q -- set of final states
  δ : Q → Option Sigma → Γ → Finset (Q × List Γ) -- transition function
open PDA

/-
TODO:
• PDA in details and summary
• Exercise!
-/

-- We have learned the CFG and PDA for the following languages:
open Examples SigmaABC

abbrev anbn : Lang SigmaABC :=
  { a^n ++ b^n | n : ℕ }

abbrev palindrome : Lang SigmaABC :=
  { w ++ List.reverse w | w : Word SigmaABC }

abbrev eqab : Lang SigmaABC :=
  { w | List.count a w = List.count b w }

-- Think:
-- • Which semnatics is used?
-- • Which is deterministic?

-- Exercise: Find the PDA for the following two

inductive SigmaBra : Type
| lr -- left round   "("
| rr -- right round  ")"
| ls -- left square  "]"
| rs -- right square "["
| lc -- left curly   "{"
| rc -- right curly  "}"
deriving Fintype, DecidableEq
open SigmaBra

abbrev balanced_brackets : Lang SigmaBra := sorry
-- L = { empty_wrod , () , [] , {} , ([]) , ({}) , {()[]}[] , ... }
-- ( , ([] , {] , ([)] ∉ L

inductive SigmaExp : Type
| zero -- "0"
| one  -- "1"
| plus -- "+"
| mult -- "*"
| lpar -- "("
| rpar -- ")"
deriving Fintype, DecidableEq
open SigmaExp

abbrev good_expression : Lang SigmaExp := sorry
-- L = { [] , 0 , 111 , 101 , 1 + 0 , (1 + 1) * 10 , ... }
-- 1+ , * , (1+2 , ... ∉ L
