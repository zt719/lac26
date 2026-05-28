import Proofs.Lang
import Proofs.CFG
import Lectures.L13

open Lang
open Examples
open Cfg
open Sum

/-
TODO :
. More on CFG
. PDA
. Exercise!
-/

/- Amibiguity
G₀ :=
E → E + E | E * E | E ^ E | (E) | D
D → 0 | 1
-/

inductive Sigma₀ : Type
| plus | times | exp | lpar | rpar | zero | one
deriving Fintype, DecidableEq
open Sigma₀

inductive NT₀ : Type
| E | D
deriving Fintype, DecidableEq
open NT₀

abbrev G₀ : CFG Sigma₀ :=
  { NT := NT₀
    S := E
    P :=
      { (E , [ inl E , inr plus , inl E ])
      , (E , [ inl E , inr times , inl E ])
      , (E , [ inl E , inr exp , inl E ])
      , (E , [ inr lpar , inl E , inr rpar ])
      , (E , [ inl D ])
      , (D , [ inr zero ])
      , (D , [ inr one ])
      }
  }

/-
• What is derivation tree of "1 + 1 * 0"?

E ⇒ E * E ⇒ E * D ⇒ E * 0 ⇒ E + E * 0 ⇒ E + D * 0 ⇒ E + 1 * 0 ⇒ D + 1 * 0 ⇒ 1 + 1 * 0
E ⇒ E + E ⇒ E + E * E ⇒ ... ⇒ 1 + 1 * 0
-/


/- Disambiguate

Method1 - add brackets:

G₁ :=
E → ( E + E ) | ( E * E ) | ( E ^ E ) | ( E ) | D
D → 0 | 1

We can derive an unique (1 + (1 * 0))
E ⇒ (E + E) ⇒ (E + (E * E)) ⇒ ... ⇒ (1 + (1 * 0))
But this changes the language

Method2 - define precedence and associativity:

• What is precedence?

1 * 0 + 1 is read as (1 * 0) + 1

• What is associativity?

1 + 2 + 3 is read as 1 + (2 + 3) # right assoc
1 + 2 + 3 is read as (1 + 2) + 3 # left assoc

We assume + is left assoc, and * is left assoc, and ^ is right assoc

G₂ :=
E  → E + E₁ | E₁      (0) (1)
E₁ → E₁ * E₂ | E₂     (2) (3)
E₂ → E₃ ^ E₂ | E₃     (4) (5)
E₃ → D | ( E )        (6) (7)
D → 0 | 1             (8) (9)

1 + 1 + 1
E ⇒ E + E₁        (0)
  ⇒ E + E₁ + E₁   (0)
  ⇒ E₁ + E₁ + E₁  (1)
  ⇒ E₂ + E₂ + E₂  (3)*3
  ⇒ E₃ + E₃ + E₃  (5)*3
  ⇒ D + D + D     (6)*3
  ⇒ 1 + 1 + 1     (9)*3
-/

/- Exericise : Write down the derivation tree of 1 ^ 1 * (0 + 1 ^ 0)-/

/- Exercise : Write down G₂ in lean -/

/- Exericise : Dangling Else

S → if B then S else S | if B then S | return 0
B → true | false

• Is this ambiguious?
• If it is, give an example.
• Disambiguate this grammar by adding precedence
if true then if false then return 0 else return 0
shouldb be interpreted as:
if true then (if false then return 0 else return 0)
-/

open pda

/- Pushdown Automata

• Definition?
• The Language of PDA?
• Instantaneous Description?
-/

abbrev L₀ : Lang SigmaBin := { w | List.count 0 w = List.count 1 w }

/- What is the PDA for L₀? -/

inductive Γ₀ : Type
| hashh | zeroo | onee  -- #
deriving Fintype, DecidableEq
open Γ₀

/- The idea: use stack to keep track of (count 0 - count 1) -/
abbrev PDA₀ : PDA SigmaBin
:= {
  Q := Fin 2
  Γ := Γ₀
  s := 0
  z₀ := hashh
  F := { 1 }
  δ q x γ :=
    match q, x, γ with
    | 0 , some 0 , hashh => {(0 , [ zeroo , hashh ])}
    | 0 , some 1 , hashh => {(0 , [ onee , hashh ])}
    | 0 , some 0 , zeroo => {(0 , [ zeroo , zeroo ])}
    | 0 , some 0 , onee  => {(0 , [])}
    | 0 , some 1 , onee  => {(0 , [ onee , onee ])}
    | 0 , some 1 , zeroo => {(0 , [])}
    | 0 , none , hashh   => {(1 , [])}
    | _,_,_ => {}
}

/- Steps of ID running 0110 on the PDA:
q0 , 011100 , #
⇒ q0 , 11100 , 0#
⇒ q0 , 1100 , #
⇒ q0 , 100 , 1#
⇒ q0 , 00 , 11#
⇒ q0 , 0 , 1#
⇒ q0 , [] , #
⇒ q1 , [] , []
-/

/- Exericise: Design a PDA of G₀ -/
