import Mathlib

open scoped BigOperators
open Finset Polynomial SimpleGraph

/-- The labelled edges represent exactly the edges of an undirected tree. -/
def FiolTreeLeeYang.IsTree {V E : Type} (src tgt : E → V) : Prop :=
  (∀ i ∈ (Set.univ : Set E), src i ≠ tgt i) ∧
  Function.Injective (fun i : (Set.univ : Set E) => s(src i, tgt i)) ∧
  (SimpleGraph.fromEdgeSet
    (Set.range fun i : (Set.univ : Set E) => s(src i, tgt i))).IsTree

/-- The split index chooses one positive part at the source of each edge. -/
def FiolTreeLeeYang.splits {E : Type} [Fintype E] [DecidableEq E]
    (n : E → ℕ) : Finset (E → ℕ) :=
  Fintype.piFinset (fun i => Finset.Icc 1 (n i - 1))

/-- The mass of a vertex is the sum of the parts at its incident endpoints. -/
def FiolTreeLeeYang.mass {V E : Type} [Fintype V] [DecidableEq V]
    [Fintype E] [DecidableEq E] (src tgt : E → V)
    (n k : E → ℕ) (v : V) : ℕ :=
  (∑ i ∈ Finset.univ.filter (fun i => src i = v), k i) +
  (∑ i ∈ Finset.univ.filter (fun i => tgt i = v), (n i - k i))

/-- The sum over edge splits and spin states in equation (2.30). -/
noncomputable def FiolTreeLeeYang.treePoly {V E : Type} [Fintype V] [DecidableEq V]
    [Fintype E] [DecidableEq E] (src tgt : E → V)
    (n : E → ℕ) (rho : (E → ℕ) → ℝ) (tau : ℝ) : Polynomial ℝ :=
  ∑ k ∈ FiolTreeLeeYang.splits n, C (rho k) *
    (∑ st : V → Bool,
      C (tau ^ (Finset.univ.filter (fun i => st (src i) ≠ st (tgt i))).card) *
        X ^ (∑ v ∈ Finset.univ.filter (fun v => st v = true),
          FiolTreeLeeYang.mass src tgt n k v))

/-- Conjecture 1 of Fiol, Martínez-Montoya and Rios Fukelman on admissible splits. -/
def wishpool_target_prop : Prop :=
  ∀ (V E : Type) [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
    (src tgt : E → V),
    FiolTreeLeeYang.IsTree src tgt →
    ∀ (n : E → ℕ), (∀ i, 2 ≤ n i) →
    ∀ (rho : (E → ℕ) → ℝ), (∀ k ∈ FiolTreeLeeYang.splits n, 0 < rho k) →
    ∀ tau ∈ Set.Icc (-1 : ℝ) 1, ∀ z : ℂ,
      ((FiolTreeLeeYang.treePoly src tgt n rho tau).map
        (algebraMap ℝ ℂ)).IsRoot z → ‖z‖ = 1
