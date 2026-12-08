# Verification

The toolchain and Mathlib release are `v4.36.0`. The independent [Challenge](../Palomar/Challenge.lean) imports Mathlib and elaborates with intentional `sorry` proofs. The [Solution](../Palomar/Solution.lean) imports the proof library.

Run the checks from the repository root.

| Command | Check |
| --- | --- |
| `lake exe cache get` | Fetches precompiled Mathlib artifacts at the pinned revision. |
| `lake build` | Builds the proof library and the Palomar modules. |
| `lake env lean scripts/Audit.lean` | Checks the library and Solution for dependencies on axioms other than `propext`, `Classical.choice`, and `Quot.sound`. |
| `lake env lake comparator --config=Palomar/comparator.json` | Compares the Challenge and Solution statements and replays the Solution proofs. |

The full build fails in the proof library. Kernel verification of the Solution and a successful Comparator run are required before submission. The [preflight workflow](../.github/workflows/palomar_preflight.yml) uses [Comparator configuration](../Palomar/comparator.json) and [formalization metadata](../Palomar/formalization.yaml) from the same commit.
