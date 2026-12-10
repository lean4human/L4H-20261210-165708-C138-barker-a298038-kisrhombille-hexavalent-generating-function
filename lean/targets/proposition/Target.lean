import Mathlib

/-- The six tags represent a vertex, three edge directions, and two face orientations. -/
private abbrev A298038Simplex := Fin 6 × ℤ × ℤ

/-- The lattice vertices of the simplex with coordinates (i,j). -/
private def a298038Support (s : A298038Simplex) : Finset (ℤ × ℤ) :=
  let i := s.2.1
  let j := s.2.2
  match s.1 with
  | 0 => {(i, j)}
  | 1 => {(i, j), (i + 1, j)}
  | 2 => {(i, j), (i, j + 1)}
  | 3 => {(i + 1, j), (i, j + 1)}
  | 4 => {(i, j), (i + 1, j), (i, j + 1)}
  | 5 => {(i + 1, j), (i, j + 1), (i + 1, j + 1)}

/-- Edges are the incidences between distinct simplices. -/
private def a298038Graph : SimpleGraph A298038Simplex where
  Adj s t := s ≠ t ∧ (a298038Support s ⊆ a298038Support t ∨ a298038Support t ⊆ a298038Support s)
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

private def a298038Root : A298038Simplex := (4, 0, 0)

private noncomputable def a298038Distance (s : A298038Simplex) : ℕ :=
  a298038Graph.dist a298038Root s

private noncomputable def a298038Count (n : ℕ) : ℕ :=
  Set.ncard {s : A298038Simplex | a298038Distance s = n}

/-- Barker's identity in all degrees, with the denominator multiplied through. -/
def wishpool_target_prop : Prop :=
  (1 - (PowerSeries.X : PowerSeries ℤ) ^ 2) ^ 2 *
      (PowerSeries.mk fun n => (a298038Count n : ℤ)) =
    1 + 6 * PowerSeries.X + 22 * PowerSeries.X ^ 2 + 6 * PowerSeries.X ^ 3 + PowerSeries.X ^ 4
