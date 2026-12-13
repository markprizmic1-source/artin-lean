module

public import Mathlib
public import FormalConjecturesProofs.ArtinPrimitiveRootsERHFC
public import OAI.NumberTheory.ExtendedRiemannHypothesis.FormalConjectures

@[expose] public section

/-!
# Proof of the statements in `Challenge.lean`

`FormalConjecturesProofs/` is Skyler Niedzielski's Lean proof of Hooley's theorem: the four Artin
statements follow from `HooleyHypothesis a`, that is, from formal-conjectures'
`ERH.ExtendedRiemannHypothesis` for the Kummer fields (Palomar PALOMAR-2026-12-09-000042,
github.com/ChironTheCentaur/formal-conjectures-proofs commit `4f4dc23`, Apache-2.0).

OpenAI's Lean library proves `ERH.ExtendedRiemannHypothesis K` for every number field `K`, in a
word-for-word copy of the same definition (`OAI.NumberTheory.ERH.extended_riemann_hypothesis`,
github.com/openai/math commit 0a7d702ba75db81ba09de7600adeefcd637588c1, files under `OAI/`).
-/

namespace ArtinPrimitiveRootsConjecture

open Polynomial in
/-- `HooleyHypothesis a` holds for every `a`, by OpenAI's proof of the extended Riemann hypothesis. -/
theorem hooleyHypothesis (a : ℤ) : HooleyHypothesis a := fun k _ =>
  letI := NumberField.of_module_finite ℚ (X ^ k - C (a : ℚ)).SplittingField
  OAI.NumberTheory.ERH.extended_riemann_hypothesis _

theorem artin_primitive_roots.parts.i (a : ℤ) (ha : ¬IsSquare a) (ha' : a ≠ -1) :
    ∃ x > 0, (S a).HasDensity x {p | p.Prime} :=
  conditional_artin_primitive_roots.parts.i a ha ha' (hooleyHypothesis a)

theorem artin_primitive_roots.parts.ii
    (a a_0 b : ℤ) (ha : a = a_0 * b ^ 2)
    (ha' : ∀ n m, m ≠ 1 → a ≠ n ^ m) (ha_0 : Squarefree a_0)
    (ha_0' : ¬a_0 ≡ 1 [ZMOD 4]) :
    (S a).HasDensity ArtinConstant {p | p.Prime} :=
  conditional_artin_primitive_roots.parts.ii a a_0 b ha ha' ha_0 ha_0' (hooleyHypothesis a)

theorem artin_primitive_roots.variants.part_ii_power_squarefreePart_not_modeq_one
    (a m b : ℕ) (ha : a = b ^ m) (hb : ∀ u v, 1 < u → b ≠ v ^ u) (hm₁ : 1 < m)
    (hm₂ : Odd m) (hb' : ¬ b.squarefreePart ≡ 1 [MOD 4]) :
    (S a).HasDensity (ArtinConstant * powCorrectionFactor m) {p | p.Prime} :=
  conditional_artin_primitive_roots.variants.part_ii_power_squarefreePart_not_modeq_one
    a m b ha hb hm₁ hm₂ hb' (hooleyHypothesis a)

theorem artin_primitive_roots.variants.part_ii_power_squarefreePart_modeq_one
    (a m b : ℕ) (ha : a = b ^ m) (hb : ∀ u v, 1 < u → b ≠ v ^ u) (hm₁ : 1 < m)
    (hm₂ : Odd m) (hb' : b.squarefreePart ≡ 1 [MOD 4]) :
    (S a).HasDensity
      (ArtinConstant * powCorrectionFactor m * entanglementFactor b m)
      {p | p.Prime} :=
  conditional_artin_primitive_roots.variants.part_ii_power_squarefreePart_modeq_one
    a m b ha hb hm₁ hm₂ hb' (hooleyHypothesis a)

end ArtinPrimitiveRootsConjecture
