# Opaque sets

Research and formalization of geometric bounds for opaque barriers. Results are developed and reviewed in pull requests.

## The unit square

How short can a set of curves be if it meets every straight line meeting a unit square? Write $b(Q)$ for the infimum length, allowing disconnected barriers and curves outside the square. The [proof draft](numerical/square-lower-bound.md) gives the lower endpoint in

$$
2.002207 \le b(Q) \le \sqrt{2}+\frac{\sqrt{6}}{2} \approx 2.638958434 .
$$

The [classical construction](https://arxiv.org/abs/1311.3323) gives the upper endpoint. Its optimality remains open. The proposed lower bound adds $0.000735$ to [Tanaka’s unrestricted bound](https://delphi.science/r/palomar/PALOMAR-2026-12-05-000065), a 49.9% increase in the excess above Jones’s bound of 2. The proof tracks how much of each corner’s diagonal projection is supplied by segments outside a specified region. A segment that supplies two corners incurs a larger loss in the integrated projection length.

The [arithmetic certificate](numerical/check_square_bound.py) checks the constants with rational bounds. The geometric argument uses lemmas from the revision of Tanaka’s Lean development pinned in the proof. The new proof awaits independent review and end-to-end Lean verification.

### Further results

- The unrestricted square infimum is the limit of finite searches over pairwise disjoint segments of one prescribed length. At each dyadic scale, a single polynomial-size system of real inequalities tests all possible arrangements. Feasibility at any scale gives a counterexample and persists under refinement. A scale at which infeasibility would certify optimality is still missing. [Equal-length reduction](paper/equal-needles.md)
- For any finite set of line directions including both diagonals, the infimum length needed to block every offset in those directions is exactly 2. Refining a finite angular grid never recovers the unrestricted lower bound. [Proof and exact finite-direction optimization](paper/finite-directions.md)
- A shorter unrestricted barrier for the equilateral triangle would shorten the classical square barrier. The proof gives an explicit factor for transferring the improvement. [Triangle substitution](paper/tripod-transfer.md)
- For every fixed number $k$ of compact components, every minimizer is a union of straight trees, and fewer than $2(4k^2+5k+8)$ edges suffice. This makes comparison with the conjectured optimum decidable for each specified $k$. A uniform component bound remains open. [Finite reduction and proof](paper/component-reduction.md)
- A sharp inequality for the length and projection of a connected set rules out shorter barriers when one component contains two opposite corners. A bounded barrier attaining the conjectured length and containing a continuum through three corners agrees with the classical construction up to a set of length zero. [Geometric estimates and equality cases](geometric/diagonal-calibration.md)

### Reproducing the checks

From the repository root, run

```sh
python3 numerical/check_square_bound.py
python3 -m unittest discover -s tools -v
```

The [opacity verifier](tools/check_square.py) reads finite lists of segments with rational endpoints. It returns either a missed line, or a successful opacity check together with rigorous lower and upper estimates for the sum of the segment lengths.

To generate the exact search for five half-unit segments, run

```sh
python3 tools/square_needle_stage.py 1 > stage1.smt2
z3 stage1.smt2
```

The [generator](tools/square_needle_stage.py) uses Python's standard library. The emitted file uses quantifier-free nonlinear real arithmetic. A satisfiable stage yields a strict counterexample. An unsatisfiable stage rules out that scale and all coarser ones. A solver response of `unknown` leaves the stage open.
