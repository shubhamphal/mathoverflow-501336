module

public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Analysis.Complex.Basic

@[expose] public section

namespace Mathoverflow501336

/-- Coordinate space `ℂⁿ = Fin n → ℂ` with its product norm. -/
abbrev CSpace (n : ℕ) : Type := Fin n → ℂ

/-- **MathOverflow 501336.** If `g : ℂⁿ → ℂⁿ` is a surjective holomorphic self-map of `ℂⁿ` and
`f ∘ g` is holomorphic (with no a priori regularity assumed on `f` and no openness, properness, or
finiteness assumed on `g`), then `f` is holomorphic. -/
theorem mathoverflow_501336 :
    ∀ (n : ℕ) (f g : (Fin n → ℂ) → (Fin n → ℂ)),
      Differentiable ℂ g → Function.Surjective g → Differentiable ℂ (f ∘ g) →
        Differentiable ℂ f := by
  sorry

/-- **Global Banach-valued holomorphic left-factor theorem.** For every `n : ℕ`, complete complex
normed space `E`, surjective holomorphic map `g : ℂⁿ → ℂⁿ`, and map `f : ℂⁿ → E` such that `f ∘ g`
is holomorphic, `f` is holomorphic. -/
theorem differentiable_of_comp_surjective {n : ℕ} {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
    {f : CSpace n → E} {g : CSpace n → CSpace n}
    (hg : Differentiable ℂ g) (hsurj : Function.Surjective g) (hfg : Differentiable ℂ (f ∘ g)) :
    Differentiable ℂ f := by
  sorry

/-- **Local connected-domain holomorphic left-factor theorem.** For open subsets `U, V ⊆ ℂⁿ` with
`U` preconnected, any complete complex normed space `E`, any holomorphic map `g : ℂⁿ → ℂⁿ` on `U`
with `g '' U = V`, and any map `f : ℂⁿ → E` with `f ∘ g` holomorphic on `U`, `f` is holomorphic
on `V`. -/
theorem differentiableOn_of_comp_surjective {n : ℕ} {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
    {U V : Set (CSpace n)} (hU : IsOpen U) (hUconn : IsPreconnected U) (hV : IsOpen V)
    {f : CSpace n → E} {g : CSpace n → CSpace n}
    (hg : DifferentiableOn ℂ g U) (hsurj : g '' U = V)
    (hfg : DifferentiableOn ℂ (f ∘ g) U) :
    DifferentiableOn ℂ f V := by
  sorry

end Mathoverflow501336

end
