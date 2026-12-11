import Mathlib

/-- Adjacency eigenvalues in decreasing algebraic order, with multiplicity. -/
noncomputable def CazenaveRandicRadius.adjEig {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (i : Fin n) : ℝ :=
  (G.isHermitian_adjMatrix ℝ).eigenvalues₀ (Fin.cast (Fintype.card_fin n).symm i)

/-- The Randić index, summing each unordered edge once. -/
noncomputable def CazenaveRandicRadius.randic {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] : ℝ :=
  Finset.sum G.edgeFinset (fun e =>
    Sym2.lift
      ⟨fun u v : Fin n => 1 / Real.sqrt ((G.degree u : ℝ) * (G.degree v : ℝ)),
        fun u v => congrArg (fun t : ℝ => 1 / Real.sqrt t)
          (mul_comm (G.degree u : ℝ) (G.degree v : ℝ))⟩ e)

/-- The conjectured inequality in Table 1, row 39, for every graph order at least two. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin (n + 2))) [DecidableRel G.Adj],
    G.Connected →
      CazenaveRandicRadius.randic G ≤
        (CazenaveRandicRadius.adjEig G 0) ^ (1 + G.radius.toNat)
