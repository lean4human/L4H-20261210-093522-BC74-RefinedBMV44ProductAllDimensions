# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani product lower bound at (4,4) in all finite dimensions

## Original statement

    Let $d$ be a positive integer and let $A,B\in M_d(\mathbb C)$ be positive semidefinite matrices. Let $\mathcal W_{4,4}$ be the set of all $\binom{8}{4}=70$ ordered words with four copies of each of two letters. For $w\in\mathcal W_{4,4}$, write $w(A,B)$ for the matrix product obtained by substituting $A$ and $B$ for the two letters and multiplying in word order.
    
    Does the inequality
    $$
    \operatorname{Tr}\bigl((AB)^4\bigr)\le
    \frac{1}{70}\sum_{w\in\mathcal W_{4,4}}\operatorname{Tr}\bigl(w(A,B)\bigr)
    $$
    hold for every such $d,A,B$? Here $\operatorname{Tr}$ is the ordinary matrix trace. The word average is real because reversing a word conjugates its trace. The trace on the left is real by taking adjoints and using cyclicity. The Lean target compares real parts and includes $d=0$, where both sides are zero.

## Source or original work

    Daniel Hägele, On the lower bound of the refined Bessis–Moussa–Villani conjecture: proof of the cases S₆,₃ and S₇,₃ for 3 × 3 matrices, arXiv:2611.00129v1 (29 October 2026), DOI 10.48550/arXiv.2611.00129. Page 2, §1, the stronger product comparison (Eₙ,ₘ) at n=m=4 and Theorem 2. Page 3, Lemma 2. Page 8, §7(iii).

## Definitions and assumptions

    Two complex positive semidefinite square matrices of any common finite size $d$. Either matrix may be singular. The mean counts each of the seventy ordered words once.
