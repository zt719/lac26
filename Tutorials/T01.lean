import Proofs.Lang

open Lang
open Examples
open SigmaABC

/-
TODO :
. Set up lean and create project
. Go through definitions in Lang.lean
. Try something
. Exericise
-/

def s0 : SigmaABC := c
def s1 : SigmaBin := 0
def s2 : SigmaBin := 1

def w0 : Word SigmaABC := [ a , a , b , c , c ]
def baba : Word SigmaABC := [ b , a , b , a ]
def cab : Word SigmaABC := [ c , a , b ]

/- Algebra of Word -/
-- _++_ : Word Sigma → Word Sigma → Word Sigma
-- [] : Word Sigma

-- Monoid
-- left_unit : [] ++ w = w
-- right_unit : w ++ [] = w
-- association : u ++ (v ++ w) = (u ++ v) ++ w

variable (Sigma : Type)

theorem left_unit : ∀ w : Word Sigma, [] ++ w = w := by
  sorry

def l1 : Lang SigmaABC := { baba , cab , [ b , b , c ] }
def l2 : Lang SigmaABC := {}
def l3 : Lang SigmaABC := { w0 , [ c , b , c ]}

/- Algebra of Language -/
-- _∪_ : Lang Sigma → Lang Sigma → Lang Sigma
-- _∩_ : Lang Sigma → Lang Sigma → Lang Sigma
-- _•_ : Lang Sigma → Lang Sigma → Lang Sigma
-- ∅ : Lang Sigma

-- l1 ∪ l3 = { baba , cab , bbc , aabcc , cbc }
-- l1 • l3 = { babaaabcc , babacbc , cabaabcc , ... }

-- l1 ∪ l2 = l2 ∪ l1
-- l1 ∪ (l2 ∪ l3) = (l1 ∪ l2) ∪ l3
-- ...

-- Q: l1 • (l2 ∪ l3) = (l1 • l2) ∪ (l1 • l3) ?

-- A: We need to prove : ∀ w : Word Sigma, w ∈ lhs ↔ w ∈ rhs

-- (→) direction:
-- if w ∈ l1 • (l2 ∪ l3)
-- must exist u ∈ l1 and v ∈ l2 ∪ l3, such that w = u ++ v
-- must be either v ∈ l2 or v ∈ l3
--   if v ∈ l2, then w = u ++ v ∈ l1 • l2 ⊆ rhs
--   if v ∈ l3, then w = u ++ v ∈ l1 • l3 ⊆ rhs

-- (←) direction: ...


-- Q: (l1 ∪ l2) • l3 = (l1 • l3) ∪ (l2 • l3) ?

-- Q: l1 • (l2 ∪ l3) with words length <= 4
-- := ?
