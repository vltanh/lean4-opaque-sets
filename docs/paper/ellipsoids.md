# Explicit constants for ellipsoids and balls

Let $\varepsilon=1.076\cdot10^{-6}$ be the excess in the published unit disk bound. For an ellipsoid $E$ with ordered semiaxes $a$, affine transport and section averaging give
$$
\Delta_n(E)\ge\frac{\varepsilon\kappa_{n-2}}{\binom n2}F(a).
$$
[Kiderlen and Pausinger, Theorem 1.2](https://arxiv.org/html/2509.08842v2)

In the notation of the [manuscript](main.pdf), let $v_P\le u_P$ be the semiaxes of the central section in direction $P$. At offset gauge $t<1$, the slice gap is at least $\varepsilon(v_P^2/u_P)\sqrt{1-t^2}$. The central section contains a disk of radius $a_n$, so $v_P\ge a_n$. Projection onto the short-axis plane gives $u_P\le a_{n-1}/j(P)$ for $j(P)>0$.

The mean of $\sqrt{1-t^2}$ over the projected ellipsoid is
$\Gamma(3/2)\Gamma(n/2)/\Gamma((n+1)/2)$ by radial integration. This is also the coarea factor $\lambda_n$. The squared length of the projection of a fixed unit vector onto a random two-plane has beta distribution with parameters $1,(n-2)/2$ for $n>2$. For $n=2$ both factors equal one. Cancel them, apply the projected-volume bound, and average $j(P)^2$ to obtain the estimate.

For a ball of radius $R$, keeping the exact values $u_P=v_P=R$ and $\vol_{n-2}(E')=\kappa_{n-2}R^{n-2}$ gives $\Delta_n(R\mathbb D_n)\ge\varepsilon\kappa_{n-2}R^{n-1}$, where $\mathbb D_n$ is the unit ball. In particular a barrier for the solid unit ball in $\mathbb R^3$ has area at least $2\pi+2.152\cdot10^{-6}$.
