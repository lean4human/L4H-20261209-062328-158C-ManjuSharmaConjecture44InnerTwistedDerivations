# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Manju–Sharma Conjecture 4.4 on inner twisted derivations in prime-power cyclotomic integer rings

## Original statement

    Under the assumptions below, Manju and Sharma conjecture that the following three assertions hold for every choice of the data.
    
    1. $D$ is inner if and only if $p^{-e_1}\operatorname{adj}(A)C\in\mathbb{Z}^{N}$.
    2. If $p^{e_1}\mid c_i$ for every $0\le i<N$, then $D$ is inner.
    3. If $p\mid c_i$ for every $0\le i<N$, then $D$ is inner.
    
    Here $\operatorname{adj}(A)$ is the classical adjugate, and the first test uses the literal printed denominator $p^{e_1}$.

## Source or original work

    Praveen Manju and Rajendra Kumar Sharma, Twisted Derivations in Algebraic Number Fields, arXiv:2412.03507v2 (9 April 2026), §4.2, Conjecture 4.4, p. 20. The cited version presents the assertion as a conjecture.

## Definitions and assumptions

    Let $p$ be any prime, $k$ a nonnegative integer with $k\ne 1$, and $n=p^k\ge 3$. Take a primitive $n$-th root of unity $\zeta$, the cyclotomic field $K=\mathbb{Q}(\zeta)$ and its ring of integers $\mathcal O_K=\mathbb{Z}[\zeta]$. Set $N=p^{k-1}(p-1)$ and use the ordered integral basis $(1,\zeta,\ldots,\zeta^{N-1})$.
    
    Let $\sigma,\tau$ be distinct nonzero $\mathbb{Z}$-algebra endomorphisms of $\mathcal O_K$, with $\sigma(\zeta)=\zeta^u$ and $\tau(\zeta)=\zeta^v$. The distinct exponents satisfy $0\le u,v<n$ and $\gcd(u,n)=\gcd(v,n)=1$. As in the hypotheses of Conjecture 4.3, let $v-u=p^{e_1}m$ with $e_1\ge 0$, $m>0$, and $p\nmid m$, where $e_1,m$ are integers.
    
    Let $D\colon\mathcal O_K\to\mathcal O_K$ be $\mathbb{Z}$-linear and satisfy $D(xy)=D(x)\tau(y)+\sigma(x)D(y)$ for every $x,y\in\mathcal O_K$. Call $D$ inner if there is $\gamma\in\mathcal O_K$ such that $D(x)=\gamma\tau(x)-\sigma(x)\gamma$ for every $x\in\mathcal O_K$.
    
    In the given basis let $A=(a_{ij})$ be the matrix of multiplication by $\tau(\zeta)-\sigma(\zeta)$, so its $j$-th column gives the coordinates of $\zeta^j(\tau(\zeta)-\sigma(\zeta))$. Define $C=(c_i)_{i=0}^{N-1}$ as the coordinate column of $D(\zeta)$ in the same basis.
