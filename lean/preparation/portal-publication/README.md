# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Egge’s Conjecture 10.11 on Fishburn permutations avoiding 1243 and 2134

## Original statement

    For a nonnegative integer $n$, write a permutation of $[n]=\{1,\ldots,n\}$ in one-line notation as $\pi_1\cdots\pi_n$. It is Fishburn if there are no indices $1\le i<i+1<j\le n$ with $\pi_i=\pi_j+1$ and $\pi_{i+1}>\pi_i$. A permutation avoids a classical pattern if it has no subsequence of the same length and relative order as that pattern.
    
    Let $F_n(B)$ be the set of Fishburn permutations of $[n]$ avoiding every pattern in $B$, and let $S_n(B)$ be the set of all permutations of $[n]$ avoiding every pattern in $B$. Prove that for every integer $n\ge0$,
    $$|F_n(1243,2134)|=|S_n(123,3241)|.$$
    At $n=0$, each class contains the empty permutation.

## Source or original work

    Eric S. Egge, Pattern-Avoiding Fishburn Permutations and Ascent Sequences, arXiv:2208.01484v1 (2022), §10, Conjecture 10.11, p. 37. Definitions are in §1, pp. 1 and 3. Egge reports verification through $n=15$.
    
    Baxter and Pudwell (2015, Proposition 12) showed that $S_n(123,3241)$ and the length-$n$ ascent sequences avoiding 021 and 102 are equinumerous, with common count $3\cdot 2^{n-1}-\binom{n+1}{2}-1$ for $n\ge1$. Their result establishes the count on the classical side. The cited TrureTuring theorem proves Egge’s equality for all $n\ge0$.

## Definitions and assumptions

    The length n ranges over the nonnegative integers. Each of 1243, 2134, 123 and 3241 is a classical pattern.
