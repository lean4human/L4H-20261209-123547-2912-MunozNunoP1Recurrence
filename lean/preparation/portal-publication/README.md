# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Muñoz–Nuño §9(ii) on recurrence of the probabilistic cellular automaton at p = 1

## Original statement

    For the synchronous binary probabilistic cellular automaton on a ring of any integer length $L\ge 3$, fix $p=1$ and $0<r<1$. Prove the following classification. If $4\mid L$, the four rotations of the repeated word $0011$ are absorbing, each forms a singleton recurrent class, and every other configuration is transient. If $4\nmid L$, the chain is irreducible and the entire configuration space is its only recurrent communicating class.

## Source or original work

    Francisco J. Muñoz and Juan Carlos Nuño, “Exact structure and metastability in a probabilistic cellular automaton between Wolfram rules 23, 77, 178 and 232”, arXiv:2611.39857v1 (29 November 2026). §9(ii), p. 12, “a proof of the recurrence structure on the edge p = 1 for every L”; the proposed classification is in §6 after Proposition 9, p. 9.

## Definitions and assumptions

    Sites are $i\in\mathbb{Z}/L\mathbb{Z}$, with state $x_i\in\{0,1\}$. Given the old configuration $x$, the outputs $y_i$ are drawn independently and applied simultaneously. If $x_{i-1}\ne x_{i+1}$, then $y_i=x_i$ with probability $1$. If the two neighbors agree, $y_i$ equals their common bit with probability $r$ and the other bit with probability $1-r$. Thus $A(x,y)=\prod_i K(x_{i-1},x_i,x_{i+1};y_i)$, using the local probabilities just specified. A communicating class consists of configurations that can reach one another by finite paths of positive-probability transitions. Such a class is recurrent exactly when no positive-probability transition leaves it.
