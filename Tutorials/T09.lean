/-
TODO:
• Definition of Turning Machine
• Example - anbncn
• Example - palindrone
• Halting Problem

https://turingmachine.io/

# Exercise : make it "anbncndn"
input: 'aabbccdd'
blank: ' '
start state: start
table:
  start:
    ' ' : {R: accept}
    a:   {write: X, R: haveA}
  haveA:
    [a,Y]: {R: haveA}
    b: {write: Y, R: haveB}
  haveB:
    [b,Z]: {R: haveB}
    c: {write: Z, R: haveC}
  haveC:
    [c, I]: {R: haveC}
    d: {write: I, R: haveD}
  haveD:
    ' ': {L: check}
    d: {L: back}
  back:
    [a,b,c,Y,Z,I]: {L: back}
    X: {R: start}
  check:
    [X,Y,Z,I]: {L: check}
    '_': {L: accept}
  accept:

Chomsky Hierarchy:
Level  | Language              | Grammar  | Automata | Examples
----------------------------
3      | Regular Language      | RE       | DFA/NFA  | { an, anbm}
2      | Context Free Language | CFG      | (N)PDA   | { anbn , ...}
1      | Context Sensitive Language | CSG | LBA      | { anbncn , ...}
0      | Recursive Enumerable  |   ?      | TM       | { ? }
-/
