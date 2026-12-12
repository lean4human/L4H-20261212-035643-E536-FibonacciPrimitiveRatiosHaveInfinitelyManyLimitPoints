# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weinstein’s conjecture on infinitely many limit points of F-primitive ratios

## Original statement

    For each $F$-primitive integer $k>1$, let $m(k)$ be the numerator of the reduced fraction $\Pi(m_F(k))=m(k)/k$ defined below. View $\mathbb{P}=\{m(k)/k : k>1,\ k\text{ is }F\text{-primitive}\}$ as a subset of $\mathbb{R}$.
    
    Prove or disprove that $\mathbb{P}$ has infinitely many distinct limit points. A real number $x$ is a limit point if every $\varepsilon>0$ admits an $r\in\mathbb{P}$ with $0<|r-x|<\varepsilon$.

## Source or original work

    F. V. Weinstein, Notes on Fibonacci Partitions, arXiv version thirteen, May 12, 2018. Section Eight, the paragraph after Figure One and immediately before Conjecture Eight dot Five.

## Definitions and assumptions

    Use the paper’s Fibonacci indexing $f_0=f_1=1$ and $f_i=f_{i-1}+f_{i-2}$ for $i\ge 2$. For a positive integer $n$, let $F(n)$ count its representations as sums of distinct $f_i$ with $i\ge 1$. For each integer $k>1$, let $m_F(k)$ be the least positive integer $n$ with $F(n)=k$. The Zeckendorf representation $n=f_{i_1}+\cdots+f_{i_h}$ has $i_1\ge 1$ and $i_{j+1}-i_j\ge 2$ for $1\le j<h$. The number $n$ is $f$-simple if all these indices have the same parity. The integer $k>1$ is $F$-primitive if $m_F(k)$ is $f$-simple.
    
    For an $f$-simple $n$, put $a_1=\lfloor(i_1-1)/2\rfloor+1$ and $a_j=\lfloor(i_j-i_{j-1})/2\rfloor+1$ for $2\le j\le h$. Then $\Pi(n)=C(a_1,\ldots,a_h)$, where the finite negative continued fraction is defined by $C()=0$ and $C(a_1,\ldots,a_h)=1/(a_1-C(a_2,\ldots,a_h))$ for $h\ge 1$. For $n=m_F(k)$ with $k$ $F$-primitive, the reduced denominator is $k$.
