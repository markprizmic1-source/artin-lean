# Artin's primitive root conjecture in Lean 4, unconditionally

Artin's conjecture (1927): if an integer $a$ is not $-1$ and not a perfect square, then $a$ is a
primitive root modulo infinitely many primes, and the set of such primes has a positive density
given by Artin's constant, with explicit correction factors when $a$ is a perfect power.

This repository proves in Lean 4 (Lean and Mathlib v4.36.0), with no hypotheses, the four
statements of Artin's conjecture that
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
(`FormalConjectures/Wikipedia/ArtinPrimitiveRootsConjecture.lean`, commit `80b5e12`) lists as
open:

- `ArtinPrimitiveRootsConjecture.artin_primitive_roots.parts.i`: positive relative density;
- `artin_primitive_roots.parts.ii`: the density equals Artin's constant
  $\prod_p \left(1 - \frac{1}{p(p-1)}\right)$ when $a$ is not a perfect power and its squarefree
  part is not $1 \bmod 4$;
- `artin_primitive_roots.variants.part_ii_power_squarefreePart_not_modeq_one` and
  `..._modeq_one`: the corrected densities for odd perfect powers.

The statements, word for word those of formal-conjectures, are in `Challenge.lean`.
`#print axioms` gives `propext`, `Classical.choice`, `Quot.sound` for all four; there is no
`sorry`, `native_decide` or `axiom` in the sources.

## How the proof is put together

- `FormalConjecturesProofs/`: **Skyler Niedzielski's** sorry-free Lean proof of Hooley's theorem
  (1967): the four statements follow from `HooleyHypothesis a`, the Riemann hypothesis for the
  Dedekind zeta functions of the Kummer fields $\mathbb{Q}(\zeta_k, a^{1/k})$
  ([ChironTheCentaur/formal-conjectures-proofs](https://github.com/ChironTheCentaur/formal-conjectures-proofs),
  commit `4f4dc23`, Palomar entry PALOMAR-2026-12-09-000042; Apache-2.0, see
  `LICENSE-APACHE-NIEDZIELSKI`).
- `OAI/`: **OpenAI's** Lean proof of the extended Riemann hypothesis for all Dedekind zeta functions,
  `OAI.NumberTheory.ERH.extended_riemann_hypothesis` (github.com/openai/math, commit
  `0a7d702ba75db81ba09de7600adeefcd637588c1`; Apache-2.0, see `LICENSE-APACHE-OAI`), whose
  `ExtendedRiemannHypothesis` is word for word the definition used by formal-conjectures and by
  Niedzielski. The abc part of the library is ported from Lean v4.34.1 to v4.36.0 as in
  [erdos373-lean](https://github.com/markprizmic1-source/erdos373-lean) (`PORTING.patch`); the
  further 838 modules that ERH needs are ported here (`PORTING-ERH.patch`: proof-level changes in
  61 OpenAI files and 3 of Niedzielski's files for Mathlib v4.36 API changes; no statement is
  changed).
- `Solution.lean`: `hooleyHypothesis a` from OpenAI's theorem, then the four statements from
  Niedzielski's conditional ones.

OpenAI's ERH proof is a preprint (11 December 2026) and has not been refereed. Hooley's theorem is
classical (C. Hooley, *On Artin's conjecture*, J. reine angew. Math. 225 (1967), 209–220).

Every Lean source file uses the Lean module system (`module`), as Palomar requires; 86 OpenAI
files that were plain files upstream were converted (module header, `public import`,
`@[expose] public section`), with no change to any statement.

## Build

```
lake exe cache get
lake build Solution Challenge
```

The full build compiles about 1,450 OpenAI modules and takes a few hours on two cores.
