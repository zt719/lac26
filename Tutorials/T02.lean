import Proofs.Lang
import Proofs.Autom

open Lang
open Examples
open SigmaABC
open Dfa
open Nfa

/-
TODO :
. Go through the definition of DFA & NFA
. See some examples
. Exercise!
-/

-- Simulator website : https://web.cs.ucdavis.edu/~doty/automata/

-- L₁ = { x | x does not end in 000 }
abbrev L₁ : DFA SigmaBin
:= {
  Q := Fin 4
  s := 0
  F := { 0 , 1 , 2 }
  δ := λ  | 0 , 0 => 1
          | 0 , 1 => 0
          | 1 , 0 => 2
          | 1 , 1 => 0
          | 2 , 0 => 3
          | 2 , 1 => 0
          | 3 , 0 => 3
          | 3 , 1 => 0
}

example : [1 , 0] ∈ L L₁ := by aesop
example : [1 , 0 , 0 , 0 ] ∈ L L₁ := by sorry

-- L₂ = { x | third-to-last bit of x is 0 }
abbrev L₂ : NFA SigmaBin
:= {
  Q := Fin 4
  S := { 0 }
  F := { 3 }
  δ := λ  | 0 , 0 => { 0 , 1 }
          | 0 , 1 => { 0 }
          | 1 , 0 => { 2 }
          | 1 , 1 => { 2 }
          | 2 , 0 => { 3 }
          | 2 , 1 => { 3 }
          | 3 , 0 => ∅
          | 3 , 1 => ∅
}

-- Exercise1 : Define a DFA which accepts words contains "cab"

-- Exercise2 : Define a NFA which accepts words contains "cab"

-- Exercise3 : Define a NFA which accepts words ends up with "cab"
