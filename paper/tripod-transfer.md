# How a shorter triangle barrier would shorten the square barrier

Write $b(K)$ for the infimum of the lengths of rectifiable sets meeting every line meeting the compact region $K$. Components may lie outside $K$. For a triangle $T$ all of whose angles are strictly below $120^\circ$, write $S(T)$ for the length of its Steiner tree. This tree has a junction at the Fermat point and three positive-length straight arms meeting at $120^\circ$. By connectedness its projections equal those of its triangular hull, so $b(T)\le S(T)$.

**Transfer lemma.** Let a barrier $B_0$ for $K$ contain such a tripod. Suppose it has finite length, and a similarity $f$ of scale $s>0$ maps the Steiner tree of $T$ onto that tripod or onto three initial portions of its arms. Then

$$
b(K)\le \mathcal H^1(B_0)-s\big(S(T)-b(T)\big).
$$

**Proof.** Delete the image of the three arms from $B_0$, keeping their three outer tips if desired. This removes exactly $sS(T)$ in Hausdorff length. Add $f(F)$, where $F$ is any barrier for $T$. Every line that met a deleted point meets $f(T)$ because the three arms lie in that triangle. Its inverse image under $f$ meets $T$, so the line hits $f(F)$. Lines meeting the retained material are already blocked. The new length is at most $\mathcal H^1(B_0)-sS(T)+s\mathcal H^1(F)$. Take the infimum over $F$. The proof permits intersections with the retained material and needs no minimizing barrier for $T$. In the curve-sum convention the same construction splits the three straight arms at their cut points.

**Equivalence for triangles.** Fix any two triangles $T,U$ with all angles strictly below $120^\circ$. Label the arm lengths of their Steiner trees $a_1,a_2,a_3$ and $c_1,c_2,c_3$. A rotation and, if necessary, a reflection match their three arm directions in any prescribed permutation. For matching labels take $s=\min_i c_i/a_i>0$. Apply the lemma to the Steiner barrier for $U$. With $\Delta(T)=S(T)-b(T)\ge0$ this gives

$$
\Delta(U)\ge s\Delta(T).
$$

Interchanging $T,U$ shows $b(U)=S(U)$ if and only if $b(T)=S(T)$. In particular the equilateral triangle suffices to decide whether **all** such Steiner tripods are optimal. A strict improvement for any one triangle gives a strict improvement for every triangle in the class. The inserted replacement can be made at any smaller positive scale.

**Explicit square consequence.** In $Q=[0,1]^2$, the classical barrier consists of the tripod from $J=(j,j)$ to $(0,0),(1,0),(0,1)$, with $j=(3-\sqrt3)/6$, and the segment from $(1/2,1/2)$ to $(1,1)$. Its total length is $\Lambda=\sqrt2+\sqrt6/2$. Its three arms have lengths $(\sqrt3-1)/\sqrt6,\sqrt{2/3},\sqrt{2/3}$. The unit equilateral triangle $E$ has arm length $1/\sqrt3$, so the largest aligned copy of its tripod at $J$ has scale $s=(\sqrt3-1)/\sqrt2$. Consequently

$$
\Lambda-b(Q)\ \ge\ \frac{\sqrt3-1}{\sqrt2}\big(\sqrt3-b(E)\big).
$$

For the right isosceles triangle with legs 1, the classical square construction uses the full Steiner tripod, so the transfer factor for that triangle is 1. Thus optimality of the classical square construction implies the triangle conjecture for the full class above. The converse for the square remains open. The transfer controls replacements of a tripod, while a competing square barrier can also rearrange the separate diagonal segment and the material serving the four corners.

The triangle conjecture, including its status for competitors of at most two components, is discussed by [Provan, Brazil, Thomas and Weng](https://arxiv.org/abs/1210.8139). The classical square construction is described by [Dumitrescu and Jiang](https://arxiv.org/abs/1311.3323). We make no priority claim for the substitution principle.
