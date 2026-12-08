# Literature comparison and review notes (8 December 2026)

## Baseline and novelty

| Reference | Scope | Result |
| --- | --- | --- |
| Jones (1962/1964) | All convex bodies, with appropriate rectifiability | Half perimeter/surface measure lower bound |
| Kawamura–Moriyama–Otachi–Pach (SoCG 2016; journal 2019) | Planar, nontriangular convex bodies | Strict body-dependent gap; unit square >= 2.00002 |
| Izumi (2016) | Equilateral triangle, side 1 | >= 1.5 + 5e-13 |
| Steinerberger (2025) | Planar barriers | Orientation stability when Jones deficit is small |
| Kiderlen–Pausinger (2026) | Square and disk | Unit square > 2 + 6.3e-5; disk > pi + 1.076e-6 |
| Kiderlen (2026), v4 | Arbitrary dimension | Orientation stability and weak-barrier characterization; explicitly leaves the fixed-body strict Jones gap open |
| Present proof draft | Every full-dimensional compact convex body, every n >= 2 | Strict gap; dimension-only explicit coefficient times F(a), matching cone upper order for every prescribed John-axis list |

Sources: [KMOP](https://doi.org/10.4230/LIPIcs.SoCG.2016.46), [Izumi](https://arxiv.org/abs/1509.03846), [Steinerberger](https://arxiv.org/abs/2501.01004), [Kiderlen–Pausinger](https://doi.org/10.1007/s10474-026-01606-x), [Kiderlen v4, Introduction](https://arxiv.org/html/2605.13449v4).

Kiderlen's introduction after (1.4) explicitly asks for a positive delta(K) for each fixed full-dimensional convex body, and describes the higher-dimensional Jones bound as the only known lower bound as of the September 28 revision. This is exactly the qualitative consequence of our theorem, for the same measurable countably rectifiable class. His thin-box example shows no universal relative positive constant depending only on dimension; its excess tends to zero linearly in thickness. The matching cone construction identifies the sharp quadratic order over prescribed John axes. We have not established that the cone is the optimizing body or the best constant.

## Very recent overlapping literature

A [Palomar record dated December 5, 2026](https://delphi.science/r/palomar/PALOMAR-2026-12-05-000065), Toru Tanaka, *Planar Opaque Set Lower Bounds for Unit Square, Unit Disk, and Equilateral Triangle*, reports a machine-checked formalization claiming bounds 2.001472 (unrestricted unit square), 2.00331 (interior unit square), pi+0.0000894 (unit disk), and 1.500166 (unit equilateral triangle). PR #1 now incorporates the MIT-licensed equilateral theorem and its supporting Lean modules. The transfer from countable curve families to this project’s Hausdorff barrier infimum is included in the source. The combined package remains uncompiled. If the disk claim is confirmed in the appropriate rectifiable class, the ball lifting formula would immediately give 2*pi+0.0001788 for the unit solid ball in R^3.

## Interpretation

- Qualitative scope: the all-dimensional positive gap and the missing planar triangles.
- Quantitative scope: for fixed dimension and fixed ordered semiaxes, the worst-case relative deficit has order (a_n/a_{n-1})^2; a lower bound based on global aspect ratio a_n/a_1 alone would miss the distinction between round needles and flat bodies.
- Numerical strength: the explicit 10^-700 normalized planar input is extremely conservative. The theorem does not replace optimized planar numerical bounds. The ellipsoid and ball corollaries instead use the much stronger published disk input.
- Originality: no explicit all-dimensional fixed-body or sharp John-axis statement was found in the searched literature. Qualitative planar affine transfer may be implicit in earlier angular stability. The proof should be independently reviewed before a claim of priority.
- Exact optima, optimizer existence, optimal constants and improved lower bounds of practical numerical size for canonical shapes remain unresolved.

## Review checklist

1. Check planar Crofton density, incidence-preserving transport, and transfer between rectifiability conventions.
2. Check compactness and continuity, section coarea, negligible exceptional slices, and John ellipsoid section estimates.
3. Check the cone optimizer, graph barrier property for tangent and base lines, and sharpness quantifiers.
4. Separately review the quantitative planar appendix: the support-contact construction, triangle alternative, and applications of the published facing-pair and outside-waste inequalities. The qualitative and sharp-order result does not need the explicit numerical input.
5. Review more recent literature and Palomar formalizations for overlap. No claim of an independently verified or kernel-checked full geometric proof is made.
