# Paper outline — Roman Abacus

Working title:

> **Roman Abacus: Exact Incidence and Tensor Carriers on the Dodecahedral Form**

This outline separates the proved mathematical contribution from the
archaeological hypothesis. It is not a submitted manuscript.

## Abstract contract

1. Construct a regular dodecahedron from coordinates.
2. Form its antipodal quotient: six face-pair registers, ten vertex-pair
   states and fifteen edge-pair couplings.
3. Identify the Petersen skeleton and dual `K6`.
4. State the balanced `2-(6,3,2)` incidence body and
   `A A^T = 3I + 2J`.
5. Give the exact rational decoder and universal left-inverse theorem.
6. Report independent executable MATLAB and Lean checks.
7. State the intrinsic-symmetry boundary: no order-six element.
8. Introduce the historical mathematical-manipulative interpretation as a
   falsifiable specimen-level hypothesis, not an established Roman function.
9. Prove the joined composition from a symmetric tensor through six
   face-axis readings and ten triple states back to the original tensor.

## 1. Introduction

- Openwork Roman/Gallo-Roman dodecahedra survive without an attested ancient
  object name, description or use instruction.
- Prior scholarship has developed corpora, secure contexts, measurement
  proposals, symbolic interpretations and experimental affordances.
- Present contribution: one exact mathematical affordance of the ideal
  dodecahedral form plus a preregisterable archaeological test program.
- Immediate limitation once: mathematical affordance does not establish
  historical intent.

## 2. Archaeological and material record

- corpus terminology, chronology and northwestern distribution;
- morphology, casting and finishing;
- find-context diversity and preservation boundary;
- specimen measurement variability;
- existing surveying, gauge, calendar, knitting, game/divination,
  candlestick, symbolic and wax-forming proposals;
- current wear, residue and alloy evidence.

Authority: `literature/LITERATURE-REVIEW.md` and
`literature/CLAIM-SOURCE-MAP.md`.

## 3. Mathematical construction

### 3.1 Regular dodecahedron and antipodal quotient

- coordinate construction;
- generated faces and edges;
- antipodal vertex, edge and face pairing;
- hemi-dodecahedron on the real projective plane.

### 3.2 Quotient graphs and design

- Petersen skeleton;
- dual hemi-icosahedron and `K6`;
- ten triples on six registers;
- `2-(6,3,2)` incidence design.

### 3.3 Gram body and exact return

For incidence matrix `A`:

```text
A A^T = 3I + 2J.
```

For `y = A^T x`, derive the closed rational decoder and prove

```text
decode (encode x) = x.
```

### 3.4 Symmetry boundary

- quotient automorphism group size 60;
- element orders `1`, `2`, `3`, `5`;
- no intrinsic order-six automorphism;
- any Six-Port order-six read sequence is externally imposed.

### 3.5 Symmetric-tensor carrier

- six dodecahedral face-normal axes;
- directional readings `q_i = n_i^T S n_i`;
- projector Gram body: diagonal `1`, off-diagonal `1/5`;
- rank-six measurement map and condition number `sqrt(5/2)`;
- closed tensor inverse;
- checked composition through the ten incidence states.

Authority: `literature/MATHEMATICAL-FOUNDATIONS.md`, `roman_abacus.m`,
`roman_tensor.m`, `RomanAbacus.lean`, `RomanTensor.lean`,
`RomanJoined.lean`, `output/REPORT.txt`, and `output/TENSOR-REPORT.txt`.

## 4. Reproducible implementation

- MATLAB generation and checks;
- Lean theorem body and pinned environment;
- source hashes;
- generated figures and GIF;
- compact Six-Port residue example;
- tensor six-axis figure and exact joined theorem;
- separation between floating geometric discovery and rational theorem.

## 5. Historical comparanda

- portable Roman counter abacus;
- inscribed d12/d20 and polyhedral oracle registers;
- surviving mathematical/engineering texts and computational tables;
- what those comparanda establish and what they do not.

Authority: `literature/SURVIVING-TEXTS.md` when complete,
`literature/MATHEMATICAL-FOUNDATIONS.md`, and `GALLERY.md`.

## 6. Falsifiable archaeological program

1. reconcile specimen corpus and measurements;
2. test antipodal aperture/ring relations;
3. map knob contact wear and residues;
4. run controlled handling/orientation experiments;
5. compare against simpler flat and linear tools;
6. implement one exact surviving procedure on the carrier;
7. state outcomes as supported, falsified, unresolved or not tested.

Authority: `literature/OPEN-QUESTIONS.md`.

## 7. Discussion

- the carrier compresses flat bookkeeping by physically preserving incidence;
- exact return is independent of any historical interpretation;
- artifact variation may encode calibration, workshop, life history or no
  mathematical structure at all;
- multi-use and symbolic/functional roles may coexist;
- a negative archaeological result leaves the mathematical theorem intact.

## 8. Conclusion

- strongest positive mathematical claim;
- exact historical question now made testable;
- finite request to museums: images/scans, face pairing, aperture/ring
  measurements, use-wear/residue and excavation context.

## Visual program

- generated rotating carrier;
- dodecahedron colored by antipodal face pairs;
- Petersen / `K6` quotient graphs;
- `6 x 10` incidence matrix;
- rights-cleared artifact gallery plates;
- one annotated specimen-measurement protocol.

## Supplement

- MATLAB source and output;
- Lean source and environment pin;
- claim–source map;
- complete APA references;
- image rights ledger;
- acknowledgments and scholarly lineage;
- machine-readable specimen data when obtained.
