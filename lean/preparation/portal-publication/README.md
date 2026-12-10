# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cioni–Ferrari–Smith conjecture on simple permutations sortable by two parallel pop stacks with bypass

## Original statement

    For each nonnegative integer $n$, let $a_n$ be the number of simple permutations of size $n$ that can be sorted into increasing order by two parallel pop stacks with a bypass operation. Prove the conjectured enumeration
    
    $$a_0=a_1=1,\qquad a_2=2,\qquad a_n=\begin{cases}F_{2n-5}-1,&n\ge 3\text{ odd},\\ F_{2n-5},&n>3\text{ even}.\end{cases}$$

## Source or original work

    Lapo Cioni, Luca Ferrari and Rebecca Smith, Sorting permutations using a pop stack with a bypass, arXiv:2503.08285v1 (11 March 2025). DOI 10.1016/j.disc.2025.114964. §9.2, unnumbered Conjecture, printed and PDF pp. 27–28, beginning “Let an be the number of simple permutations of size n”. The statement explicitly specifies two pop stacks in parallel with bypass. The sortable class is established in §8, Propositions 8.1 and 8.2 (pp. 22 and 24).

## Definitions and assumptions

    A permutation of size $n$ is a one-line permutation of $\{1,\ldots,n\}$, with the empty permutation allowed at $n=0$. A pattern occurs when a subsequence has the same relative order as that pattern. A permutation is simple if no contiguous block of length $\ell$ with $2\le \ell<n$ has a set of $\ell$ consecutive integer values.
    
    A pop stack releases its entire contents in one pop operation, and a bypass sends an input entry directly to the output. Propositions 8.1 and 8.2 of the cited paper characterize the permutations sortable by the two parallel pop stacks with bypass as the class
    
    $$C=\operatorname{Av}(2341,25314,42513,42531,45213,45231,52314,642135,642153).$$
    
    Here $\operatorname{Av}$ denotes simultaneous avoidance of every listed pattern. The Fibonacci numbers satisfy $F_0=0$, $F_1=1$ and $F_{j+2}=F_{j+1}+F_j$ for $j\ge 0$.
