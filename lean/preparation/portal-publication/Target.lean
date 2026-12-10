import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Kronecker

variable {S E : Type} [Fintype S] [DecidableEq S] [Fintype E] [DecidableEq E]

noncomputable def SteadyPriorReversibility.partialTrace
    (joint : Matrix (S × E) (S × E) ℂ) : Matrix S S ℂ :=
  fun a b => ∑ e, joint (a, e) (b, e)

/-- Forward channel from Eq. (1). -/
noncomputable def SteadyPriorReversibility.channel
    (U : Matrix (S × E) (S × E) ℂ) (ξ : Matrix E E ℂ)
    (X : Matrix S S ℂ) : Matrix S S ℂ :=
  SteadyPriorReversibility.partialTrace (U * (X ⊗ₖ ξ) * Uᴴ)

/-- Hilbert–Schmidt adjoint of the forward channel. -/
noncomputable def SteadyPriorReversibility.channelAdjoint
    (U : Matrix (S × E) (S × E) ℂ) (ξ : Matrix E E ℂ)
    (Y : Matrix S S ℂ) : Matrix S S ℂ :=
  SteadyPriorReversibility.partialTrace
    (Uᴴ * (Y ⊗ₖ (1 : Matrix E E ℂ)) * U * ((1 : Matrix S S ℂ) ⊗ₖ ξ))

/-- Petz recovery map from Eq. (2). -/
noncomputable def SteadyPriorReversibility.petz
    (U : Matrix (S × E) (S × E) ℂ) (ξ : Matrix E E ℂ)
    (γ X : Matrix S S ℂ) : Matrix S S ℂ :=
  let inverseRoot := (CFC.sqrt (SteadyPriorReversibility.channel U ξ γ))⁻¹
  CFC.sqrt γ * SteadyPriorReversibility.channelAdjoint U ξ (inverseRoot * X * inverseRoot) * CFC.sqrt γ

/-- Tabletop reverse map from Eq. (3). -/
noncomputable def SteadyPriorReversibility.tabletopReverse
    (U : Matrix (S × E) (S × E) ℂ) (η : Matrix E E ℂ)
    (X : Matrix S S ℂ) : Matrix S S ℂ :=
  SteadyPriorReversibility.partialTrace (Uᴴ * (X ⊗ₖ η) * U)

/-- A single environmental density matrix implements the Petz map on all inputs. -/
def SteadyPriorReversibility.IsTTR
    (U : Matrix (S × E) (S × E) ℂ) (ξ : Matrix E E ℂ) (γ : Matrix S S ℂ) : Prop :=
  ∃ η : Matrix E E ℂ, η.PosSemidef ∧ η.trace = 1 ∧
    ∀ X, SteadyPriorReversibility.petz U ξ γ X = SteadyPriorReversibility.tabletopReverse U η X

/-- Universal assertion in Song, Kwon and Scarani, § V, item 2. -/
def wishpool_target_prop : Prop :=
  ∀ (S E : Type) [Fintype S] [DecidableEq S] [Fintype E] [DecidableEq E]
    (U : Matrix (S × E) (S × E) ℂ) (ξ : Matrix E E ℂ) (γ : Matrix S S ℂ),
    U ∈ Matrix.unitaryGroup (S × E) ℂ → ξ.PosSemidef → ξ.trace = 1 → γ.PosDef → γ.trace = 1 →
    SteadyPriorReversibility.channel U ξ γ = γ → SteadyPriorReversibility.IsTTR U ξ γ
