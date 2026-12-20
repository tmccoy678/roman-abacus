import Mathlib

open Matrix BigOperators

namespace RomanAbacus

abbrev Port := Fin 6
abbrev State := Fin 10

/--
The six antipodal face-pair registers by ten antipodal vertex-pair states of
the hemi-dodecahedral quotient generated independently in MATLAB.
-/
def A : Matrix Port State ℚ := ![
  ![1, 1, 1, 1, 0, 0, 1, 0, 0, 0],
  ![1, 1, 0, 0, 1, 1, 0, 1, 0, 0],
  ![1, 0, 1, 0, 1, 0, 0, 0, 1, 1],
  ![0, 1, 0, 1, 0, 1, 0, 0, 1, 1],
  ![0, 0, 1, 0, 0, 1, 1, 1, 1, 0],
  ![0, 0, 0, 1, 1, 0, 1, 1, 0, 1]
]

/-- The exact Gram body `3I + 2J`, displayed entrywise. -/
def G : Matrix Port Port ℚ := ![
      ![5, 2, 2, 2, 2, 2],
      ![2, 5, 2, 2, 2, 2],
      ![2, 2, 5, 2, 2, 2],
      ![2, 2, 2, 5, 2, 2],
      ![2, 2, 2, 2, 5, 2],
      ![2, 2, 2, 2, 2, 5]
    ]

/-- The Gram body of the six-by-ten incidence carrier. -/
def gram : Matrix Port Port ℚ := fun i k => ∑ j, A i j * A k j

/-- The exact Gram identity `A Aᵀ = 3I + 2J`. -/
theorem gram_identity : gram = G := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [gram, A, G, Fin.sum_univ_succ]

/-- Encode six register values as the ten visible triple-state readings. -/
def encode (x : Port → ℚ) : State → ℚ := ![
  x 0 + x 1 + x 2,
  x 0 + x 1 + x 3,
  x 0 + x 2 + x 4,
  x 0 + x 3 + x 5,
  x 1 + x 2 + x 5,
  x 1 + x 3 + x 4,
  x 0 + x 4 + x 5,
  x 1 + x 4 + x 5,
  x 2 + x 3 + x 4,
  x 2 + x 3 + x 5
]

/-- Sum of the ten visible readings. -/
def readingSum (y : State → ℚ) : ℚ :=
  y 0 + y 1 + y 2 + y 3 + y 4 + y 5 + y 6 + y 7 + y 8 + y 9

/-- Recover six register values from any ten-state reading body. -/
def decode (y : State → ℚ) : Port → ℚ := ![
  (y 0 + y 1 + y 2 + y 3 + y 6 - (2 / 5 : ℚ) * readingSum y) / 3,
  (y 0 + y 1 + y 4 + y 5 + y 7 - (2 / 5 : ℚ) * readingSum y) / 3,
  (y 0 + y 2 + y 4 + y 8 + y 9 - (2 / 5 : ℚ) * readingSum y) / 3,
  (y 1 + y 3 + y 5 + y 8 + y 9 - (2 / 5 : ℚ) * readingSum y) / 3,
  (y 2 + y 5 + y 6 + y 7 + y 8 - (2 / 5 : ℚ) * readingSum y) / 3,
  (y 3 + y 4 + y 6 + y 7 + y 9 - (2 / 5 : ℚ) * readingSum y) / 3
]

/-- The ten triple readings contain five copies of the six-register sum. -/
lemma sum_encode (x : Port → ℚ) : ∑ j, encode x j = 5 * ∑ i, x i := by
  simp [encode, Fin.sum_univ_succ]
  ring

/-- The Roman Abacus carrier is an exact left inverse over the rationals. -/
theorem decode_encode (x : Port → ℚ) : decode (encode x) = x := by
  funext i
  fin_cases i <;> simp [decode, encode, readingSum] <;> ring

def sixPortResidues : Port → ℚ := ![1, 5, 7, 11, 13, 17]

theorem sixPortResidues_encoded :
    encode sixPortResidues = ![13, 17, 21, 29, 29, 29, 31, 35, 31, 35] := by
  funext j
  fin_cases j <;> norm_num [encode, sixPortResidues]

theorem sixPortResidues_return :
    decode (encode sixPortResidues) = sixPortResidues :=
  decode_encode sixPortResidues

end RomanAbacus
