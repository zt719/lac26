{-# LANGUAGE GADTs #-}
{-# LANGUAGE DataKinds #-}
{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use camelCase" #-}

{-
S → ABC
A → aA | ε
B → b | ε
C → c | d
-}

-- Nonterminal Symbols
data NT = S | A | B | C

-- Syntax Tree
data Tree (n :: NT) where
    -- S → ABC
    S_ABC :: Tree A -> Tree B -> Tree C -> Tree S 
    -- A → aA
    A_aA  :: Tree A -> Tree A
    -- A → ε
    A_eps :: Tree A
    -- B → b
    B_b   :: Tree B
    -- B → ε
    B_eps :: Tree B
    -- C → c
    C_c   :: Tree C
    -- C → d
    C_d   :: Tree C

instance Show (Tree n) where
    show (S_ABC a b c) = "S(" ++ show a ++ ", " ++ show b ++ ", " ++ show c ++ ")"
    show (A_aA a)      = "A(a, " ++ show a ++ ")"
    show A_eps         = "A(ε)"
    show B_b           = "B(b)"
    show B_eps         = "B(ε)"
    show C_c           = "C(c)"
    show C_d           = "C(d)"

type Parser (n :: NT) = String -> Maybe (Tree n, String)

-- S → ABC
parseS :: Parser S
parseS xs =
  case parseA xs of
    Nothing -> Nothing
    Just (aTree , xs') ->
      case parseB xs' of
        Nothing -> Nothing
        Just (bTree , xs'') ->
          case parseC xs'' of
            Nothing -> Nothing
            Just (cTree , xs''') ->
              Just (S_ABC aTree bTree cTree , xs''')

-- A → aA | ε
parseA :: Parser A
parseA ('a' : xs) =
  case parseA xs of
    Nothing -> Nothing
    Just (aTree, xs') -> Just (A_aA aTree, xs')
parseA xs = Just (A_eps, xs)

-- B → b | ε
parseB :: Parser B
parseB ('b' : xs) = Just (B_b, xs)
parseB xs         = Just (B_eps, xs)

-- C → c | d
parseC :: Parser C
parseC ('c' : xs) = Just (C_c, xs)
parseC ('d' : xs) = Just (C_d, xs)
parseC xs         = Nothing

-- Top-level parse
parse :: String -> Maybe (Tree S, String)
parse = parseS