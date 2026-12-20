# Dodecahedral tensor carrier

## Contract

Let `S` be a symmetric `3 x 3` tensor and let `n₁,...,n₆` be unit vectors on
the six antipodal face-normal axes of a regular dodecahedron. Measure

```text
q_i = n_i^T S n_i.
```

The six measurements reconstruct all six independent components of `S`.

## Projector frame

Set `P_i = n_i n_i^T`. The Frobenius Gram body is

```text
tr(P_i P_j) = 1      if i = j
tr(P_i P_j) = 1/5    if i ≠ j.
```

Thus

```text
G = (4/5) I + (1/5) J,
G^-1 = (5/4) I - (1/8) J.
```

The reconstruction is

```text
c_i = (5/4) q_i - (1/8) sum_j q_j
S   = sum_i c_i P_i.
```

The six-axis measurement matrix has rank six and condition number
`sqrt(5/2)`, checked in `roman_tensor.m`.

## Lean theorem

`RomanTensor.lean` avoids floating geometry. It writes the six readings using
the algebraic coefficients

```text
(5-r)/10, (5+r)/10, r/5
```

and proves universal exact return from the single premise `r^2 = 5`, then
specializes to `r = Real.sqrt 5`.

`RomanJoined.lean` proves the exact composition

```text
S -> q(S) -> encodeReal(q(S)) -> recoverReadings -> decodeTensor -> S.
```

## Application boundary

The theorem applies to any symmetric second-order tensor representation. It
does not by itself supply a constitutive model, boundary conditions, a finite-
element discretization, or evidence that Roman users performed tensor
reconstruction. Those are separate application and historical bridges.
