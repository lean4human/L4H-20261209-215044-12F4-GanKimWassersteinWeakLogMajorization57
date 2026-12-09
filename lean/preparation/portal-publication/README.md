# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gan–Kim Conjecture 5.7 on weak log-majorization monotonicity of Wasserstein power means

## Original statement

    Let \(A,B\) be complex Hermitian positive definite matrices of the same finite size \(m\), and let \(0<t<1\). Write \(X\#Y=X^{1/2}(X^{-1/2}YX^{-1/2})^{1/2}X^{1/2}\) for the metric geometric mean. The binary Wasserstein mean is
    \[
    X\diamond_tY=(1-t)^2X+t^2Y+t(1-t)\bigl[X(X^{-1}\#Y)+(X^{-1}\#Y)X\bigr].
    \]
    All real powers and matrix logarithms are evaluated by spectral functional calculus. For \(p>0\), put \(F_t(p)=(A^p\diamond_t B^p)^{1/p}\). Write \(X\prec_{\mathrm{w\,log}}Y\) for weak log-majorization, meaning
    \[
    \prod_{i=1}^{k}\lambda_i(X)\le \prod_{i=1}^{k}\lambda_i(Y)
    \qquad (1\le k\le m),
    \]
    where \(\lambda_1\ge\cdots\ge\lambda_m\) are the eigenvalues in decreasing order.
    
    Does \(F_t(p)\) decrease in weak log-majorization to the log-Euclidean mean as \(p\downarrow0\) for every such \(m,A,B,t\)? The conjecture asserts
    \[
    F_t(p)\prec_{\mathrm{w\,log}} F_t(q)\quad\text{for all real }0<p<q,
    \qquad
    \lim_{p\downarrow0}F_t(p)=\exp((1-t)\log A+t\log B).
    \]

## Source or original work

    Luyining Gan and Sejong Kim, Weak log-majorization between the geometric and Wasserstein means, arXiv:2301.07934v4 (10 June 2023). §5, p. 16, Conjecture 5.7 and the preceding paragraph on removing the hypothesis (5.15) of Theorem 5.6.

## Definitions and assumptions

    The inputs \(A,B\) are positive definite, \(0<t<1\), and the power parameters in each comparison are real numbers with \(0<p<q\).
