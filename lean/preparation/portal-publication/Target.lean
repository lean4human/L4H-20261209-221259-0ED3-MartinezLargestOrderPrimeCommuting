import Mathlib

/-- G_π: elements whose order has no prime divisor outside π; includes 1. -/
def MartinezLargestOrderPrimeTarget.piElements (G : Type*) [Group G] [Finite G] (π : Set ℕ) : Set G :=
  {x | ∀ p : ℕ, p.Prime → p ∣ orderOf x → p ∈ π}

/-- A π-subgroup: all prime divisors of its cardinality belong to π. -/
def MartinezLargestOrderPrimeTarget.isPiSubgroup {G : Type*} [Group G] [Finite G]
    (π : Set ℕ) (N : Subgroup G) : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ Nat.card N → p ∈ π

/-- O_π(G): the supremum of all normal π-subgroups of the finite group G. -/
noncomputable def MartinezLargestOrderPrimeTarget.piCore (G : Type*) [Group G] [Finite G] (π : Set ℕ) : Subgroup G :=
  sSup {N : Subgroup G | N.Normal ∧ MartinezLargestOrderPrimeTarget.isPiSubgroup π N}

/-- |C_G(x)_π| / |G_π|, using the existing centralizer and rational division. -/
noncomputable def MartinezLargestOrderPrimeTarget.commutingFraction (G : Type*) [Group G] [Finite G]
    (π : Set ℕ) (x : G) : ℚ :=
  (Nat.card {y : G // y ∈ MartinezLargestOrderPrimeTarget.piElements G π ∧ y ∈ Subgroup.centralizer ({x} : Set G)} : ℚ) /
    (Nat.card {y : G // y ∈ MartinezLargestOrderPrimeTarget.piElements G π} : ℚ)

/-- The unnumbered largest-prime question following Theorem 4.7 in §4 of
arXiv:2307.09868v3: Theorem A with the largest prime divisor of o(x). -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Finite G],
    ∀ π : Set ℕ, (∀ p : ℕ, p ∈ π → p.Prime) → π.Nonempty →
      ∀ x : G, x ∈ MartinezLargestOrderPrimeTarget.piElements G π → x ∉ MartinezLargestOrderPrimeTarget.piCore G π →
        ∃ q : ℕ, q.Prime ∧ q ∣ orderOf x ∧
          (∀ p : ℕ, p.Prime → p ∣ orderOf x → p ≤ q) ∧
          MartinezLargestOrderPrimeTarget.commutingFraction G π x ≤ 1 / (q : ℚ)
