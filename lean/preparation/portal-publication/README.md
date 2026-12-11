# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Algebraicity of the ordinary generating function of OEIS A347858

## Original statement

    For each nonnegative integer $n$, define
    
    $$
    a(n)=\frac{(9n)!}{(3n)!\,(2n)!}
          \frac{\Gamma(1+n/2)}{\Gamma(1+9n/2)},
    \qquad n=0,1,2,\ldots .
    $$
    
    With $z=2^4 3^{12}x^2$, the ordinary generating function is
    
    $$
    \begin{aligned}
    A(x) &= \sum_{n\ge 0}a(n)x^n\\
    &= H\!\left(
      (\tfrac{1}{18},\tfrac{5}{18},\tfrac{7}{18},\tfrac{11}{18},\tfrac{13}{18},\tfrac{17}{18}),
      (\tfrac14,\tfrac13,\tfrac12,\tfrac23,\tfrac34);\,z\right)\\
    &\quad +512x\,H\!\left(
      (\tfrac59,\tfrac79,\tfrac89,\tfrac{10}{9},\tfrac{11}{9},\tfrac{13}{9}),
      (\tfrac34,\tfrac56,\tfrac76,\tfrac54,\tfrac32);\,z\right).
    \end{aligned}
    $$
    
    The hypergeometric series uses the rising factorial convention
    
    $$
    H(\boldsymbol{\alpha},\boldsymbol{\beta};z)
    ={}_6F_5(\boldsymbol{\alpha};\boldsymbol{\beta};z)
    =\sum_{m\ge 0}
     \frac{\prod_{i=1}^{6}(\alpha_i)_m}{m!\,\prod_{j=1}^{5}(\beta_j)_m}z^m,
    \qquad
    (u)_m=\prod_{r=0}^{m-1}(u+r),\quad (u)_0=1.
    $$
    
    Bala conjectured that $A(x)$ is algebraic over $\mathbb{Q}(x)$. Equivalently, show that there exists a nonzero polynomial $P(X,Y)\in\mathbb{Q}[X,Y]$ such that $P(x,A(x))=0$ in $\mathbb{Q}[[x]]$.

## Source or original work

    Peter Bala, The On-Line Encyclopedia of Integer Sequences, entry A347858. See the ordinary generating function paragraph in the Formula field.

## Definitions and assumptions

    The series are formal power series over the rationals. Every sequence index is a nonnegative integer, including zero. The gamma function defines fractional factorials by $t!=\Gamma(1+t)$.
