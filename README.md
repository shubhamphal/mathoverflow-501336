# Holomorphicity of a Left Factor Through a Surjective Holomorphic Map (MathOverflow 501336)

Unconditional, formally verified Lean 4 affirmative resolution of
[MathOverflow question 501336](https://mathoverflow.net/questions/501336) (*"Composition of two
functions is holomorphic and second is holomorphic then first is holomorphic"*, asked by AlexVIM,
October 2025; cross-posted at [Math StackExchange 5100513](https://math.stackexchange.com/questions/5100513)),
together with its local connected-domain and complex-Banach-valued generalizations and a standalone
AMS LaTeX paper.

## Main Results

For $n \ge 2$, a globally surjective holomorphic (even polynomial) map $g : \mathbb{C}^n \to \mathbb{C}^n$
need be neither open, nor proper, nor quasi-finite. Combining a self-contained holomorphic
constant-rank and order-of-vanishing Lindelöf stratification with Baire category isolation, Hartogs
and Riemann removable-singularity extensions, and dense-complement approximation from the regular
locus $\{\det Dg \neq 0\}$, we prove with **no** a priori continuity, local boundedness, or
measurability assumption on $f$ and **no** openness, properness, or finiteness assumption on $g$:

1. **`Mathoverflow501336.mathoverflow_501336`**: For every $n \in \mathbb{N}$ and all maps
   $f, g : \mathbb{C}^n \to \mathbb{C}^n$, if $g$ is holomorphic and surjective and $f \circ g$ is
   holomorphic, then $f$ is holomorphic.
2. **`Mathoverflow501336.differentiableOn_of_comp_surjective`**: For every $n \in \mathbb{N}$, open
   subsets $U, V \subseteq \mathbb{C}^n$ with $U$ preconnected, complete complex normed space $E$,
   holomorphic map $g : \mathbb{C}^n \to \mathbb{C}^n$ on $U$ with $g(U) = V$, and arbitrary map
   $f : \mathbb{C}^n \to E$ such that $f \circ g$ is holomorphic on $U$, the map $f$ is holomorphic
   on $V$.
3. **`Mathoverflow501336.differentiable_of_comp_surjective`**: Global complex-Banach-valued
   specialization ($U = V = \mathbb{C}^n$).

The specification `Challenge.lean` (47 lines) uses zero custom definitions beyond Mathlib's
`Differentiable`, `DifferentiableOn`, `IsOpen`, `IsPreconnected`, and `Function.Surjective`. All
theorems depend strictly on `[propext, Classical.choice, Quot.sound]` (`0` `sorry`, `0` custom
axioms, `0` `decide`/`native_decide`, `0` `maxHeartbeats` overrides).

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (47 lines, zero custom definitions).
- `Solution.lean` — re-exports `Mathoverflow501336` for mechanical verification by `lake comparator`.
- `Mathoverflow501336.lean` — complete self-contained Lean 4 proof (3,671 lines).
- `paper/mathoverflow_501336.tex`, `paper/mathoverflow_501336.pdf` — standalone AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification.
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
