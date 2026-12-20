import RomanAbacus
import RomanTensor

namespace RomanJoined

noncomputable section

/--
Carry the six directional readings of a symmetric tensor through the ten
hemi-dodecahedral triple states.
-/
def encodeReal (x : RomanAbacus.Port → ℝ) : RomanAbacus.State → ℝ := ![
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

def realReadingSum (y : RomanAbacus.State → ℝ) : ℝ :=
  y 0 + y 1 + y 2 + y 3 + y 4 + y 5 + y 6 + y 7 + y 8 + y 9

def carry (r : ℝ) (S : RomanTensor.Component → ℝ) : RomanAbacus.State → ℝ :=
  encodeReal (RomanTensor.encode r S)

/-- Recover the six directional readings from their ten-state carrier. -/
def recoverReadings (y : RomanAbacus.State → ℝ) : RomanAbacus.Port → ℝ := ![
  (y 0 + y 1 + y 2 + y 3 + y 6 - (2 / 5 : ℝ) * realReadingSum y) / 3,
  (y 0 + y 1 + y 4 + y 5 + y 7 - (2 / 5 : ℝ) * realReadingSum y) / 3,
  (y 0 + y 2 + y 4 + y 8 + y 9 - (2 / 5 : ℝ) * realReadingSum y) / 3,
  (y 1 + y 3 + y 5 + y 8 + y 9 - (2 / 5 : ℝ) * realReadingSum y) / 3,
  (y 2 + y 5 + y 6 + y 7 + y 8 - (2 / 5 : ℝ) * realReadingSum y) / 3,
  (y 3 + y 4 + y 6 + y 7 + y 9 - (2 / 5 : ℝ) * realReadingSum y) / 3
]

/-- The rational Roman Abacus incidence proof lifts entrywise to real values. -/
theorem recover_encode_real (x : RomanAbacus.Port → ℝ) :
    recoverReadings (encodeReal x) = x := by
  funext i
  fin_cases i <;>
    simp [recoverReadings, encodeReal, realReadingSum] <;>
    ring

/-- The ten-state carrier returns every tensor's six directional readings. -/
theorem recover_carry {r : ℝ} (S : RomanTensor.Component → ℝ) :
    recoverReadings (carry r S) = RomanTensor.encode r S :=
  recover_encode_real (RomanTensor.encode r S)

/--
End-to-end composition: tensor -> six face-axis readings -> ten triple states
-> six readings -> exact tensor.
-/
theorem tensor_through_carrier {r : ℝ} (hr : r ^ 2 = 5)
    (S : RomanTensor.Component → ℝ) :
    RomanTensor.decode r (recoverReadings (carry r S)) = S := by
  rw [recover_carry]
  exact RomanTensor.decode_encode hr S

theorem sqrtFive_tensor_through_carrier (S : RomanTensor.Component → ℝ) :
    RomanTensor.decode RomanTensor.sqrtFive
      (recoverReadings (carry RomanTensor.sqrtFive S)) = S :=
  tensor_through_carrier RomanTensor.sqrtFive_sq S

end

end RomanJoined
