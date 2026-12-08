# Verification

The toolchain and Mathlib release are `v4.36.0`. The independent [Challenge](../Palomar/Challenge.lean) imports Mathlib and uses `sorry` to mark the comparison targets. The [Solution](../Palomar/Solution.lean) proves those declarations from the library. Both environments use the [shared definition block](../OpaqueSets/Defs.lean).

Run the checks from the repository root.

| Command | Check |
| --- | --- |
| `lake exe cache get` | Fetches precompiled Mathlib artifacts at the pinned revision. |
| `lake build` | Builds the proof library and the Palomar modules. |
| `lake env lean scripts/Audit.lean` | Checks the library and Solution for dependencies on axioms other than `propext`, `Classical.choice`, and `Quot.sound`. |
| `python3 scripts/sync_challenge_defs.py --check` | Checks the Challenge's copy of the shared definitions. |
| `lake env lake comparator --config=Palomar/comparator.json` | Compares the Challenge and Solution statements and replays the Solution proofs with Lean and NanoDa. |

The Solution export also passes verified replay with con-ron `v4.37.0-rc2`, the checker release pinned by the Palomar verifier for this toolchain.

Palomar's hosted preflight fetches a public GitHub commit. The [preflight workflow](../.github/workflows/palomar_preflight.yml) uses the [Comparator configuration](../Palomar/comparator.json) and [formalization metadata](../Palomar/formalization.yaml) from that commit.
