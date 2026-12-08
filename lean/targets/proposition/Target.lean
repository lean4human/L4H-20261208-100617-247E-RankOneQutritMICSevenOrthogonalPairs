import Mathlib.Analysis.Matrix.PosDef

/- The MIC predicate and pair count follow TrureTuring's
   QutritRankOneMicOrthogonalPairs at 319003fd4fb142c40fd66dcc33ac1295944461b1. -/

open Matrix
open scoped ComplexOrder

abbrev QutritRankOneMIC.Effects := Fin 9 → Matrix (Fin 3) (Fin 3) ℂ

/-- Nine positive semidefinite rank-one effects summing to the identity and spanning
the Hermitian matrices over ℝ. Positive semidefiniteness already implies Hermiticity. -/
def QutritRankOneMIC.IsRankOneMIC (E : QutritRankOneMIC.Effects) : Prop :=
  (∀ a, (E a).PosSemidef) ∧ (∑ a, E a) = 1 ∧ (∀ a, (E a).rank = 1) ∧
    (∀ a, (E a).IsHermitian) ∧
    ∀ H : Matrix (Fin 3) (Fin 3) ℂ, H.IsHermitian →
      ∃ c : Fin 9 → ℝ, H = ∑ a, c a • E a

/-- Increasing pairs represent unordered pairs of distinct effects. -/
noncomputable def QutritRankOneMIC.orthogonalPairs (E : QutritRankOneMIC.Effects) :
    Finset (Fin 9 × Fin 9) := by
  classical
  exact Finset.univ.filter (fun p => p.1 < p.2 ∧ Matrix.trace (E p.1 * E p.2) = 0)

/-- DeBrota, Fuchs and Stacey, arXiv:1812.08762v5, Conjecture 1 on page 6. -/
def wishpool_target_prop : Prop :=
  ∀ E : QutritRankOneMIC.Effects,
    QutritRankOneMIC.IsRankOneMIC E → (QutritRankOneMIC.orthogonalPairs E).card ≤ 7
