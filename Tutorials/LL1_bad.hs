{-# LANGUAGE GADTs #-}
{-# LANGUAGE DataKinds #-}
{-# OPTIONS_GHC -Wno-unrecognised-pragmas #-}
{-# HLINT ignore "Use camelCase" #-}

{-
A → Aa | ε
-}

-- Nonterminal Symbols
data NT = A

-- Syntax Tree
data Tree (n :: NT) where
  -- A → Aa
  A_Aa  :: Tree A -> Tree A 
  -- A → ε
  A_eps :: Tree A

instance Show (Tree n) where
  show (A_Aa aTree) = "A(" ++ show aTree ++ ", a)"

type Parser (n :: NT) = String -> Maybe (Tree n, String)

-- A → Aa | ε
parseA :: Parser A
parseA xs =
  case parseA xs of
    Nothing -> Just (A_eps , xs)
    Just (aTree , xs') -> Just (A_Aa aTree , xs') 