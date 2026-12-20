# Mathematical Foundations of the Roman Abacus Candidate

## Result first

The ideal regular dodecahedron carries an exact and unusually economical
incidence structure. Antipodal identification turns its surface into the
hemi-dodecahedron on the real projective plane: 6 face pairs, 10 vertex pairs,
and 15 edge pairs. Its skeleton is the Petersen graph, and its dual
hemi-icosahedron has `K_6` as its skeleton. The ten triangular faces of that
dual form a `2-(6,3,2)` block design. Consequently, its \(6\times10\)
point–block incidence matrix \(A\) satisfies

\[
AA^{\mathsf T}=3I_6+2J_6,
\]

so \(x\mapsto A^{\mathsf T}x\) is injective over the rationals and has a closed
left inverse. This is a mathematical carrier result. It says nothing by itself
about the historical function of Roman copper-alloy dodecahedra.

The distinction is structural. The theorem uses the incidence relation of an
ideal dodecahedron, not the archaeological holes, ring counts, knob diameters,
alloy, wear, residue, or find context. A historical mathematical-manipulative
claim must connect at least some of those observable features to a repeatable
ancient operation.

## 1. Dodecahedron–icosahedron duality

A regular dodecahedron has

- 12 pentagonal faces;
- 20 vertices, with three faces incident at each vertex; and
- 30 edges, with two faces incident at each edge.

The regular icosahedron is its dual: dodecahedral faces correspond to
icosahedral vertices, dodecahedral vertices to icosahedral faces, and edges to
edges. The face and vertex counts therefore exchange:

\[
(V,E,F)_{\mathrm{dod}}=(20,30,12),\qquad
(V,E,F)_{\mathrm{ico}}=(12,30,20).
\]

This is standard polytope duality, not an archaeological inference. A modern
reference for regular and projective regular polytopes is
[McMullen and Schulte (2002)](https://doi.org/10.1017/CBO9780511546686).

## 2. Antipodal quotient and the real projective plane

The boundary of a convex regular dodecahedron is topologically a sphere.
Identify every surface point with its antipode. The quotient

\[
S^2/(p\sim -p)
\]

is the real projective plane \(\mathbb{RP}^2\). Because no vertex, edge, or
face is fixed by the antipodal map, the cells occur in pairs:

\[
20/2=10\text{ vertex pairs},\quad
30/2=15\text{ edge pairs},\quad
12/2=6\text{ face pairs}.
\]

The quotient cellulation is the **hemi-dodecahedron**, customarily denoted
\(\{5,3\}_5\). Its Euler characteristic is

\[
10-15+6=1,
\]

as required for \(\mathbb{RP}^2\). Its one-skeleton is the Petersen graph.
Equivalently, the ordinary dodecahedron graph is a two-fold antipodal cover of
the Petersen graph.

Applying the same quotient to the dual icosahedron gives the
**hemi-icosahedron** \(\{3,5\}_5\), with

\[
(V,E,F)=(6,15,10).
\]

Its one-skeleton is `K_6`: every one of its six vertices is adjacent to all
five others. The ten faces are triangles. The hemi-icosahedron and
hemi-dodecahedron are dual maps on \(\mathbb{RP}^2\). These identifications are
treated in the projective-regular-polytope literature, including
[McMullen and Schulte (2002)](https://doi.org/10.1017/CBO9780511546686).

## 3. The `2-(6,3,2)` incidence design

Take the six antipodal dodecahedral face pairs as **points**. At each of the ten
antipodal vertex pairs, exactly three face pairs meet; treat that triple as a
**block**. Dually, the six points are the vertices of the hemi-icosahedron and
the ten blocks are its triangular faces.

The parameters are

\[
v=6,\quad b=10,\quad k=3,\quad r=5,\quad \lambda=2.
\]

They mean:

- each block contains \(k=3\) points;
- each point lies in \(r=5\) blocks; and
- each unordered pair of points occurs together in exactly
  \(\lambda=2\) blocks.

The usual design identities check:

\[
vr=bk=30,
\qquad
r(k-1)=\lambda(v-1)=10.
\]

This particular construction from antipodal icosahedron vertices is stated
explicitly as Proposition 7 by
[Yamasaki (1978)](https://doi.org/10.2977/prims/1195189068). Standard design
terminology and incidence-matrix methods are covered by
[Cameron and van Lint (1991)](https://doi.org/10.1017/CBO9780511623714).

The design can also be viewed as a 3-uniform hypergraph on six vertices with
ten hyperedges. That view is helpful if operations depend on simultaneous
three-port states rather than only pairwise adjacency. Incidence matrices,
bipartite representations, simplicial complexes, and adjacency tensors are
different encodings and should not be conflated. For higher-order network
representations see
[Battiston et al. (2020)](https://doi.org/10.1016/j.physrep.2020.05.004);
for an adjacency-hypermatrix spectral theory see
[Cooper and Dutle (2012)](https://doi.org/10.1016/j.laa.2011.11.018); and for
general tensor decompositions see
[Kolda and Bader (2009)](https://doi.org/10.1137/07070111X).

## 4. Incidence matrix and Gram identity

Let \(A\in\{0,1\}^{6\times10}\) have rows indexed by the six face pairs and
columns indexed by the ten vertex pairs:

\[
A_{ij}=1 \quad\Longleftrightarrow\quad
\text{face pair }i\text{ is incident with vertex pair }j.
\]

Each diagonal entry of \(AA^{\mathsf T}\) is a row weight, hence 5. Each
off-diagonal entry is the number of blocks containing the corresponding pair
of points, hence 2. Therefore

\[
AA^{\mathsf T}=(r-\lambda)I+\lambda J=3I+2J.
\]

This is the standard BIBD incidence identity specialized to
\((v,k,\lambda)=(6,3,2)\). In the local project the entrywise identity for the
explicit matrix is also proved over \(\mathbb Q\) as `gram_identity` in
[RomanAbacus.lean](../RomanAbacus.lean).

The eigenvalues make the information content transparent:

- along the all-ones vector, \(3I+2J\) has eigenvalue \(3+2(6)=15\);
- on the five-dimensional sum-zero subspace, it has eigenvalue 3.

Both are positive, so \(A\) has row rank six. Thus the ten readings retain all
six rational register values.

## 5. Exact encode/decode law

For \(x\in\mathbb Q^6\), encode by

\[
y=A^{\mathsf T}x\in\mathbb Q^{10}.
\]

Every coordinate of \(y\) is the sum of the three registers incident at one
antipodal vertex pair. Because every row of \(A\) has five ones,

\[
\mathbf 1^{\mathsf T}y
=\mathbf 1^{\mathsf T}A^{\mathsf T}x
=5\,\mathbf 1^{\mathsf T}x.
\]

Now

\[
Ay=AA^{\mathsf T}x=3x+2(\mathbf 1^{\mathsf T}x)\mathbf1.
\]

Substitute \(\mathbf1^{\mathsf T}x=(1/5)\mathbf1^{\mathsf T}y\):

\[
\boxed{
x=\frac13\left(Ay-\frac25(\mathbf1^{\mathsf T}y)\mathbf1\right).
}
\]

This is a universal rational left inverse: it holds for every \(x\), not only a
test vector. The local Lean theorem `decode_encode` proves this exact statement
for the explicit fixed matrix. The example

\[
x=(1,5,7,11,13,17)
\]

encodes to

\[
y=(13,17,21,29,29,29,31,35,31,35)
\]

and returns exactly; both the example and universal return are checked in
[RomanAbacus.lean](../RomanAbacus.lean).

The ten-coordinate body is redundant. For an arbitrary observed
\(\tilde y\), decoding always yields a candidate \(x\), while the residual

\[
\tilde y-A^{\mathsf T}\operatorname{decode}(\tilde y)
\]

tests whether the readings lie in the six-dimensional carrier subspace. That
residual interpretation is immediate linear algebra; it is not evidence that
an ancient operator performed error correction.

## 6. Centered simplex and tight-frame interpretation

Define the centered incidence matrix

\[
B=A-\tfrac12J_{6\times10}.
\]

Every column of \(A\) has three ones and three zeros, so the columns of \(B\)
sum to zero. Direct calculation gives

\[
BB^{\mathsf T}=3I-\tfrac12J.
\]

On the five-dimensional subspace \(\mathbf1^\perp\), this is \(3I\); on the
all-ones direction it is zero. Hence the six centered row vectors form a
regular simplex in a five-dimensional subspace, with squared norm \(5/2\) and
pairwise inner product \(-1/2\). They are a tight frame for that subspace with
frame bound 3.

This is the precise frame claim. The uncentered rows are **not** a tight frame
for all of \(\mathbb R^6\), because their Gram body has eigenvalues 15 and 3.
Finite tight-frame reconstruction is surveyed by
[Benedetto and Fickus (2003)](https://doi.org/10.1023/A:1021323312367), and
design-based frame constructions are developed by
[Fickus, Mixon, and Tremain (2012)](https://doi.org/10.1016/j.laa.2011.06.027).

## 7. Automorphisms and the order-six boundary

The projective map/design automorphism group has 60 elements and is isomorphic
to \(A_5\). Its element-order inventory is

| element order | count |
|---:|---:|
| 1 | 1 |
| 2 | 15 |
| 3 | 20 |
| 5 | 24 |

The counts agree with the conjugacy classes of \(A_5\), independently listed
by the [ATLAS of Finite Group
Representations](https://brauer.maths.qmul.ac.uk/Atlas/alt/A5/). There is no
element of order 6.

The local MATLAB enumeration independently returned the same 60 automorphisms
and order counts in [REPORT.txt](../output/REPORT.txt). The division of
evidence matters:

- the projective-polytope literature supplies the abstract group
  identification;
- MATLAB enumerates the automorphisms of the locally generated incidence
  body; and
- the current Lean file checks the fixed matrix algebra, not the automorphism
  enumeration.

Therefore an oriented six-step traversal can be added as an external cycle on
the six registers, but it is not an intrinsic symmetry of this quotient. Any
historical hypothesis that requires the object itself to supply an intrinsic
order-six generator is false for the ideal quotient design. A historical user
could still impose an external order by a mark, starting face, grip, memorized
rule, stand, or surrounding apparatus; archaeological evidence for such a
convention would then be required.

## 7.1 Six-axis symmetric-tensor carrier

The same ideal solid supplies a second exact carrier. Let

\[
S=\begin{pmatrix}
S_{xx}&S_{xy}&S_{xz}\\
S_{xy}&S_{yy}&S_{yz}\\
S_{xz}&S_{yz}&S_{zz}
\end{pmatrix}
\]

be any symmetric real `3 x 3` tensor, and let \(n_1,\ldots,n_6\) be unit
vectors on the six antipodal face-normal axes of a regular dodecahedron.
Measure

\[
q_i=n_i^{\mathsf T}S n_i.
\]

Writing \(P_i=n_i n_i^{\mathsf T}\), the Frobenius Gram body is

\[
\operatorname{tr}(P_iP_j)=
\begin{cases}
1,&i=j,\\
1/5,&i\ne j.
\end{cases}
\]

Hence

\[
G=\frac45I+\frac15J,
\qquad
G^{-1}=\frac54I-\frac18J,
\]

and the closed reconstruction is

\[
c_i=\frac54q_i-\frac18\sum_jq_j,
\qquad
S=\sum_i c_iP_i.
\]

The generated measurement matrix has rank six and condition number
\(\sqrt{5/2}\). `roman_tensor.m` checks the geometric frame and a numerical
specimen. `RomanTensor.lean` proves exact return for every symmetric tensor
from the algebraic premise \(r^2=5\), then specializes to \(r=\sqrt5\).

`RomanJoined.lean` proves the two carriers compose exactly:

\[
S\longmapsto(q_i)_{i=1}^6
\longmapsto A^{\mathsf T}q
\longmapsto q
\longmapsto S.
\]

This theorem supplies a mathematically exact interface for symmetric stress,
strain, diffusion, permeability and related second-order tensors. It does not
supply a constitutive law, boundary condition, physical discretization or
historical attribution.

## 8. Polyhedral dice and symbolic registers in antiquity

Ancient polyhedra sometimes did carry explicit discrete registers. The
comparison class is real but must be kept separate from the hollow,
knobbed, openwork Gallo-Roman dodecahedra.

- Louvre MNC 882 is a rock-crystal icosahedral die dated to the second or
  third century CE. Its 20 faces bear Latin letters A–V paired with Roman
  numerals I–XX; the collection record notes worn vertices and edges
  ([Musée du Louvre, 2025](https://collections.louvre.fr/en/ark:/53355/cl010305520)).
- Louvre AF 897 is a much smaller, solid twelve-sided object, probably
  hematite, with Greek symbols corresponding to 1–12 and an Antonine date
  ([Musée du Louvre, 2024](https://collections.louvre.fr/en/ark:/53355/cl010048719)).
- A Metropolitan Museum faience icosahedron from Egypt bears Greek letters;
  its broad date is second century BCE to fourth century CE
  ([Metropolitan Museum of Art, n.d.](https://www.metmuseum.org/art/collection/search/551070)).
- A first-century CE limestone icosahedron from Dakhleh Oasis bears 20 divine
  names in Demotic. Minas-Nerpel argues for an oracular procedure while
  preserving uncertainty about how it was operated
  ([Minas-Nerpel, 2007](https://archiv.ub.uni-heidelberg.de/propylaeumdok/4080/)).
- The solid silver-over-lead dodecahedron excavated at Saint-Pierre, Geneva,
  bears the twelve zodiac names. It came from a fourth-century fill and is
  materially and morphologically distinct from the hollow openwork class
  ([Cervi-Brunier, 1985](https://www.e-periodica.ch/cntmng?pid=zak-003:1985:42::425)).

These objects establish that Greco-Roman and Roman-period makers used
polyhedra as inscribed finite registers, dice, or possible oracular selectors.
They do not establish that uninscribed openwork dodecahedra were dice, nor that
the local six-register law was known or used.

## 9. Abacus precedent: physical, computational, and cognitive

### Roman physical precedent

Portable Roman counter abaci are direct archaeological evidence for compact
exact-state calculating devices. Museo Nazionale Romano inventory 65054, for
example, is an Imperial Roman bronze portable counter abacus measuring
11.5 by 7.2 cm
([Museo Galileo, n.d.](https://exhibits.museogalileo.it/archimedes/object/PortableCounterAbacus.html)).
Maher and Makowski review literary and inscriptional evidence for Roman
arithmetic, including fractions, while emphasizing the limits of reconstructing
the exact procedures actually used
([Maher & Makowski, 2001](https://doi.org/10.1086/449557)).

This precedent supports only a broad proposition: Roman users possessed
portable discrete calculating instruments. It does not connect any particular
dodecahedron to arithmetic.

### Soroban as an exact discrete carrier

A soroban represents a digit by a finite bead state and a multidigit number by
an ordered product of such states. Two community-authored problems hosted on
MathWorks' official MATLAB Cody service make the software analogy explicit:
Problem 136 decodes a valid \(7\times N\) logical bead matrix to an integer, and
Problem 169 performs the inverse encoding
([Tran, n.d.-a](https://www.mathworks.com/matlabcentral/cody/problems/136-read-a-soroban-abacus);
[Tran, n.d.-b](https://www.mathworks.com/matlabcentral/cody/problems/169-set-a-soroban-abacus)).
They are useful as software precedent for a finite encode/decode contract, not
as scholarship or historical evidence.

### Mental-abacus evidence

Experimental cognition gives a well-bounded account of what intensive abacus
practice can support:

- Expert operators can calculate without the physical device, and motor
  interference can impair some operators
  ([Hatano et al., 1977](https://doi.org/10.1016/0010-0277%2877%2990016-6)).
- Mental-abacus users appear to manipulate a visuospatial representation with
  column-wise substructure; verbal interference is comparatively weak
  ([Frank & Barner, 2012](https://doi.org/10.1037/a0024427)).
- A three-year randomized classroom trial found arithmetic advantages for
  mental-abacus instruction, but no change in basic cognitive abilities;
  initial spatial working memory moderated learning
  ([Barner et al., 2016](https://doi.org/10.1111/cdev.12515)).
- A modern review synthesizes behavioral and neural findings while noting
  differences among studies
  ([Wang, 2020](https://doi.org/10.3389/fnins.2020.00913)).

These results show that exact nonlinguistic numerical states can be represented
and manipulated through learned visuospatial/motor routines. They do not show
that every symmetric tactile object naturally becomes a calculating device,
and they cannot bridge the archaeological gap without object-specific evidence.

## 10. Manipulatives, tactility, and transfer

A meta-analysis of 55 studies found small-to-moderate advantages for concrete
mathematical manipulatives over abstract-symbol-only instruction, with effects
dependent on instructional conditions
([Carbonneau et al., 2013](https://doi.org/10.1037/a0031084)). A systematic
review of **concreteness fading** argues for linking concrete states explicitly
to increasingly abstract representations rather than assuming that physical
interaction automatically yields transferable abstraction
([Fyfe et al., 2014](https://doi.org/10.1007/s10648-014-9249-3)).

For this candidate, that literature suggests a testable educational design:

1. define each physical state and permitted transition exactly;
2. link the state to the six-vector and ten-reading notation;
3. teach the inverse law explicitly; and
4. compare retention and transfer against a flat diagram, cards, beads, and a
   conventional abacus.

Success would support the modern object as a mathematical manipulative. It
would still not establish ancient use.

## 11. What is proved, suggested, and still open

| Level | Claim | Status |
|---|---|---|
| Standard mathematics | Antipodal dodecahedron quotient is the hemi-dodecahedron on \(\mathbb{RP}^2\); skeleton Petersen; dual skeleton \(K_6\). | Established. |
| Standard/design mathematics | The ten dual triangles form a `2-(6,3,2)` design. | Established. |
| Local checked result | The explicit \(A\) has \(AA^{\mathsf T}=3I+2J\) and the rational decoder is a left inverse. | Proved in the local Lean file. |
| Local computational result | Generated geometry has 6/10/15 antipodal cells; its design enumeration has 60 automorphisms of orders 1, 2, 3, 5 and none of order 6. | Checked by the local MATLAB program/report. |
| Mathematical affordance | The ideal quotient can carry six rational values redundantly in ten triple sums. | Established for the defined encoding. |
| Modern manipulative | A physical realization can be learnable, usable, robust, or superior to simpler controls. | Experimental question. |
| Historical function | Roman/Gallo-Roman openwork bronze dodecahedra were used for this mathematics. | Unsupported at present. |

The mathematical carrier is real. The historical attribution requires a new
evidence chain from measured specimens, traces and contexts to a specific
operation, preferably with predictions made before inspecting held-out
artifacts.

See [REFERENCES-APA.md](REFERENCES-APA.md) for the complete verified
bibliography and [OPEN-QUESTIONS.md](OPEN-QUESTIONS.md) for the shortest tests
that could move the historical claim.
