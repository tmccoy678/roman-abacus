# Roman Abacus

This is an exact mathematical carrier built from a regular dodecahedron. It does
not claim that Roman bronze dodecahedra historically served this purpose.

![Roman Abacus rotating through its six-register carrier](output/roman-abacus.gif)

[**Scroll through the surviving artifact gallery →**](GALLERY.md)

## Checked result

`roman_abacus.m` constructs a regular dodecahedron from golden-ratio
coordinates and derives every combinatorial layer from the geometry:

- 12 faces, 20 vertices, and 30 edges;
- 6 antipodal face pairs, 10 antipodal vertex pairs, and 15 antipodal edge
  pairs;
- the hemi-dodecahedral quotient with Petersen-graph skeleton;
- the dual hemi-icosahedral quotient with `K6` skeleton;
- the balanced `6 x 10` face-pair/vertex-pair incidence matrix;
- an exact six-value encoder/decoder;
- the quotient-design automorphism orders.

The central identity is

```text
A*A' = 3*I + 2*J
```

where the six rows are antipodal face pairs and the ten columns are antipodal
vertex pairs. Every row contains five ones, every column contains three ones,
and every pair of rows occurs together in exactly two columns. If
`y = A' * x`, then

```text
x = (A*y - (2/5)*sum(y)*ones(6,1))/3.
```

## Tensor carrier

The same six antipodal face axes also reconstruct every symmetric `3 x 3`
tensor. For face-axis unit vectors `n_i` and tensor `S`, define

```text
q_i = n_i' * S * n_i.
```

The six rank-one projectors have Gram matrix with diagonal `1` and
off-diagonal `1/5`. Their measurement map has rank six and condition number
`sqrt(5/2)`. The closed inverse is

```text
c_i = (5/4)*q_i - (1/8)*sum(q)
S   = sum_i c_i * (n_i*n_i').
```

`RomanTensor.lean` proves exact return for every symmetric real tensor using
only the algebraic relation `r^2 = 5`, then specializes to `r = sqrt(5)`.
`RomanJoined.lean` proves the end-to-end composition

```text
symmetric tensor
  -> 6 face-axis readings
  -> 10 triple-state readings
  -> 6 face-axis readings
  -> the original tensor.
```

Run in MATLAB from the repository root:

```matlab
roman_abacus
```

Run the independent Lean check:

```bash
lake update
lake build RomanAbacus RomanTensor RomanJoined
```

Generated files go to `output/`. The script checks one important boundary:
the quotient design has 60 automorphisms of orders 1, 2, 3, and 5, but none of
order 6. The oriented Six-Port Law can therefore supply an external traversal
of the six registers; its order-six generator is not an intrinsic symmetry of
this quotient.

The first complete run passed on MATLAB R2026a. The Lean body is pinned to Lean
4.36.0 and Mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.
See `CHECKED.md` for the closed body and source hashes, and `COMPATIBILITY.md`
for the host-local A/B release note.

See `RELATION-MAP.md` for the exact boundary with Totilas, Valegro, the private
polynomial-machine anatomy, and the Oriented Six-Port Law.

[`Concordia`](https://github.com/tmccoy678/concordia) is an independent checked
arithmetic companion for constructive reconstruction, unique prime-power
lifting, finite-field cyclicity, Euler's criterion, and quadratic reciprocity.

## Repository map

- `roman_abacus.m` — generated geometry, quotient, graph, design and decoder checks
- `RomanAbacus.lean` — finite Gram identity and universal rational exact return
- `roman_tensor.m` — six-axis symmetric-tensor reconstruction and conditioning
- `RomanTensor.lean` — universal exact tensor reconstruction over `r² = 5`
- `RomanJoined.lean` — checked tensor/incidence composition
- `roman_abacus_gif.m` — checked-result animation
- `GALLERY.md` — scrollable, rights-cleared artifact plates
- `PAPER-OUTLINE.md` — manuscript architecture and evidence routing
- `output/` — compact report, figures, result body and GIF
- `RELATION-MAP.md` — exact boundaries with neighboring work
- `BRIDGE-GRAPH.md` — typed cross-repository lineage and backlink state
- `RELATED-WORK.md` — repository links without transferred claims
- `literature/` — archaeology, mathematics, surviving texts, sources and tests

## License

Code and original documentation are released under Apache-2.0. Third-party
sources cited in the literature packet retain their own rights.

