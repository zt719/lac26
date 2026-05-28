/- TODO:
• Definition of LL(1)
• Left recursion
• Nullable set, first set and follow set
• Satisfying LL(1) conditions
• Removing left recursion
• Exercise!
-/

/-
• Setting:
A, B, C, ... ∈ Non-terminals
a, b, c, ... ∈ Terminals
α, β, γ, ... ∈ Sentential forms

• LL(1):
Scan from left to right, Produce leftmost derivation, 1 token lookahead parsing

parse : String → Maybe (Tree, String)

S → ABC
A → aA | ε
B → b | ε
C → c | d
(see example: LL1.hs)

-- S → ABC → aABC → aaABC → aaBC → aabC → aabc

• Left Recursive:
Grammar is left recursive there exists a derivation A ⇒ Aα

A → Aa | ε
(see example: LL1_bad.hs)

-- A → Aa → Aaa → Aaaa → aaa

A → BaB
B → Cb | ε
C → Ab | Ac

-- A → BaB → CbaB → AbbaB

• Nullable set:
nullable : CFG → Set NT
The nullable set of grammar is a set of nonterminal symbols
that can derives to ε in some steps

• First set:
first : Sent → Set T
The first set of a sentenial α is a set of terminal
symbols that are expected to see as the first token.

• Follow set:
follow : NT → Set T
The follow set of a nonterminal symbol A is set of terminal
symbols that are expected to see after parsing A.

• Conditions for LL(1):
  • No ambiguity
  • No left recursion
  • Disjointness of first sets
  • Disjointness of first and follow sets

• Removing left recursion:

If we have immediate left recursive productions:

  A → Aα₁ | Aα₂ | ... | Aαₘ | β₁ | β₂ | ...| βₙ

Then we can do this:

  A → β₁A' | β₂A' | ... | βₙA'
  A' → α₁A' | α₂A' | ... | αₘA' | ε

If we have non-immediate left recursion grammar,
we first convert it to immediate one and then apply the algorithm.
-/

/- Exercise:

S → ABB | BBC | CA
A → aA | ε
B → Bb | ε
C → cC | d

1) Compute the nullable sets

2) Compute the first and following sets for each NT

3) Is this LL(1)? If not, why and construct an equivalent LL(1) grammar
-/
