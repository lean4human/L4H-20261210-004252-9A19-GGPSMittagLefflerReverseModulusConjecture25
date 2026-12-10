# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Garrappa–Gerhold–Popolizio–Simon Conjecture 25 on the Reverse Mittag–Leffler Modulus Inequality

## Original statement

    For every pair of real parameters $1<\alpha<2$ and $\beta\ge0$, the following three conditions are equivalent.
    
    - For every $z\in\mathbb{C}$, $|E_{\alpha,\beta}(z)|\ge E_{\alpha,\beta}(\operatorname{Re} z)$.
    - $\alpha-1\le\beta\le\alpha$.
    - The reciprocal $x\mapsto 1/E_{\alpha,\beta}(x)$ is completely monotone on $(0,\infty)$.

## Source or original work

    Roberto Garrappa, Stefan Gerhold, Marina Popolizio and Thomas Simon, “On some inequalities for the two-parameter Mittag-Leffler function in the complex plane,” arXiv:2410.11852v4 (2025). Journal of Mathematical Analysis and Applications 551(1), 129588, DOI 10.1016/j.jmaa.2025.129588. Section 4, Conjecture 25, p. 18.

## Definitions and assumptions

    Use the convergent two-parameter Mittag–Leffler series in equation (1.1).
    
    $$
    E_{\alpha,\beta}(z)=\sum_{k=0}^{\infty}\frac{z^k}{\Gamma(\alpha k+\beta)}
    \qquad(\alpha>0,\ \beta\in\mathbb{R},\ z\in\mathbb{C}).
    $$
    
    The reciprocal Gamma function takes the value zero at the nonpositive integers. For real arguments, $E_{\alpha,\beta}$ is real-valued. Complete monotonicity here means that $f$ is smooth and strictly positive on $(0,\infty)$ and satisfies
    
    $$
    (-1)^n f^{(n)}(x)\ge0\qquad(n\in\mathbb{N},\ x>0).
    $$
