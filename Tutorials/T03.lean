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

/-
TODO :
. Last week: NFA → DFA
. Go through RE
  . Defintion
  . The language of RE
. Exercise!
-/

-- Simulator website : https://web.cs.ucdavis.edu/~doty/automata/

-- Recall the NFA from last week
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

-- Applying subset construction:
abbrev L₂dfa : DFA SigmaBin
:= {
  Q := Fin 8
  s := 0
  F := { 3 , 5 , 6 , 7 }
  δ := λ  | 0 , 0 => 1
          | 0 , 1 => 0
          | 1 , 0 => 4
          | 1 , 1 => 2
          | 2 , 0 => 5
          | 2 , 1 => 6
          | 3 , 0 => 1
          | 3 , 1 => 0
          | 4 , 0 => 7
          | 4 , 1 => 6
          | 5 , 0 => 4
          | 5 , 1 => 2
          | 6 , 0 => 5
          | 6 , 1 => 3
          | 7 , 0 => 7
          | 7 , 1 => 6
}

example : [1 , 0 , 0 , 0 ] ∈ L L₂dfa := by aesop

-- Three aspects of language in LAC:
-- 1. by set theory directly ({aab, bab, ...} / {x | such that x is ... })
-- 2. by automata (DFA/NFA/...)
-- 3. by grammar (RE/...)

open Kleene

-- Exercise: Define a RE which has language L₂
def anyBin : RE SigmaBin := sym 0 + sym 1
def anyBinWord : RE SigmaBin := anyBin ★
def reL₂ : RE SigmaBin := anyBinWord ⋅ sym 0 ⋅ anyBin ⋅ anyBin

-- Exercise: Define a RE which contains "cab"
def anyWordABC : RE SigmaABC := (sym a + sym b + sym c) ★
def justCab : RE SigmaABC := sym c ⋅ sym a ⋅ sym b
def cab : RE SigmaABC := anyWordABC ⋅ justCab ⋅ anyWordABC

-- Exercise: Define a RE which excludes "cab" = Σ* \ {Σ* cab Σ*}
def noCab : RE SigmaABC := sorry
/-
Okay, I think it is not easy to define directly.

An easy and general way is to start by building a DFA/NFA
which contains "cab" and then flipping around accepting states
and non-accepting states. Then we perform (subset construction
to convert NFA to DFA and then) state elimination to minimize
DFA and convert DFA to RE (which you will learn very soon)
-/

-- Exercise: Define a RE which contains exact one "cabc"
def oneCab : RE SigmaABC := sorry
/-
Okay, this one is not trivial as well.

Assume we already have (noCabc, justCabc : RE SigmaABC), and
if one naively defines the target RE as
  (noCabc ⋅ justCabc ⋅ noCabc)
then it would be wrong, as the last "c" from (justCabc) can
append with "abc" from (noCabc).

Instead we can build its corresponding DFA and then do the
conversion. We build a DFA which recognizes language that
contains "cabc" and build a DFA which excludes word "cabc".
Then the target DFA can be obtained by "gluing" them together
while taking care of the edge case carefully
-/
