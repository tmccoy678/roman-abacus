import Mathlib

namespace RomanTensor

noncomputable section

abbrev Component := Fin 6
abbrev Reading := Fin 6

/-- Squared short coordinate of a normalized icosahedral axis. -/
def shortSq (r : ℝ) : ℝ := (5 - r) / 10

/-- Squared long coordinate of a normalized icosahedral axis. -/
def longSq (r : ℝ) : ℝ := (5 + r) / 10

/-- Product of the short and long coordinates when `r² = 5`. -/
def cross (r : ℝ) : ℝ := r / 5

/--
Symmetric-tensor coordinates are ordered
`[Sxx, Syy, Szz, Sxy, Sxz, Syz]`.

The six readings are `nᵢᵀ S nᵢ` on the six unoriented dodecahedral face axes.
-/
def encode (r : ℝ) (x : Component → ℝ) : Reading → ℝ := ![
  longSq r * x 1 + shortSq r * x 2 - 2 * cross r * x 5,
  longSq r * x 1 + shortSq r * x 2 + 2 * cross r * x 5,
  shortSq r * x 0 + longSq r * x 2 - 2 * cross r * x 4,
  shortSq r * x 0 + longSq r * x 2 + 2 * cross r * x 4,
  longSq r * x 0 + shortSq r * x 1 - 2 * cross r * x 3,
  longSq r * x 0 + shortSq r * x 1 + 2 * cross r * x 3
]

def readingSum (q : Reading → ℝ) : ℝ :=
  q 0 + q 1 + q 2 + q 3 + q 4 + q 5

/-- Coefficients of the six rank-one projectors in the tight-frame inverse. -/
def coeff (q : Reading → ℝ) : Reading → ℝ := fun i =>
  (5 / 4 : ℝ) * q i - (1 / 8 : ℝ) * readingSum q

/-- Reconstruct the six independent components of a symmetric 3×3 tensor. -/
def decode (r : ℝ) (q : Reading → ℝ) : Component → ℝ :=
  let c := coeff q
  ![
    shortSq r * (c 2 + c 3) + longSq r * (c 4 + c 5),
    longSq r * (c 0 + c 1) + shortSq r * (c 4 + c 5),
    shortSq r * (c 0 + c 1) + longSq r * (c 2 + c 3),
    cross r * (c 5 - c 4),
    cross r * (c 3 - c 2),
    cross r * (c 1 - c 0)
  ]

/-- The six readings contain twice the tensor trace. -/
lemma readingSum_encode (r : ℝ) (x : Component → ℝ) :
    readingSum (encode r x) = 2 * (x 0 + x 1 + x 2) := by
  simp [readingSum, encode, shortSq, longSq, cross]
  ring

/--
Universal tensor reconstruction over the quadratic relation `r² = 5`.

Taking `r = √5` gives the six normalized dodecahedral face axes generated in
MATLAB. The proof uses only the algebraic projector body, not floating data.
-/
theorem decode_encode {r : ℝ} (hr : r ^ 2 = 5) (x : Component → ℝ) :
    decode r (encode r x) = x := by
  funext i
  fin_cases i <;>
    simp [decode, coeff, readingSum, encode, shortSq, longSq, cross] <;>
    ring_nf <;>
    rw [hr] <;>
    ring

def sqrtFive : ℝ := Real.sqrt 5

lemma sqrtFive_sq : sqrtFive ^ 2 = 5 := by
  simp [sqrtFive]

theorem sqrtFive_exact_return (x : Component → ℝ) :
    decode sqrtFive (encode sqrtFive x) = x :=
  decode_encode sqrtFive_sq x

def sampleTensor : Component → ℝ := ![1, 5, 11, 2, 3, 7]

theorem sampleTensor_return :
    decode sqrtFive (encode sqrtFive sampleTensor) = sampleTensor :=
  sqrtFive_exact_return sampleTensor

end

end RomanTensor
