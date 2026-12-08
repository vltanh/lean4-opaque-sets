# Short segments meeting prescribed rational lines

Given a finite family of rational lines, a rational length limit $h\ge 0$, and an integer $n\ge 0$, one can decide by rational arithmetic whether at most $n$ closed segments of length at most $h$ meet every line. Segments may be anywhere in the plane. They may touch, cross, or degenerate to points.

## A finite catalogue

Ignore duplicate lines. Form the finite vertices of their line arrangement by intersecting pairs of nonparallel lines. Include the following segments of length at most $h$.

- Singletons at all arrangement vertices and at the perpendicular foot from the origin to each input line.
- The segments joining every pair of vertices.
- For every vertex and every input line, the perpendicular from the vertex to that line.
- For each parallel pair of lines, the segment between the perpendicular feet from the origin to the two lines.

For $p$ lines this lists $O(p^4)$ candidate segments before duplicates and length filtering. All coordinates are rational, including when an actual feasible placement uses irrational endpoints.

**Completeness.** Take any nonempty subfamily hit by a segment $ab$ of length at most $h$. For each line assign one closed half-plane to $a$ and the opposite closed half-plane to $b$, consistently with their positions. An endpoint on a line can receive either allowed sign. Intersecting the chosen half-planes gives nonempty planar polyhedra $U$ and $V$. Every segment joining $U$ to $V$ meets this subfamily. Their distance is attained and at most $h$. Indeed $U-V$ is a polyhedron, by polyhedral projection, and its nearest point to the origin exists.

If that distance is zero, a common point belongs to every line of the subfamily. It is an arrangement vertex as soon as two of its lines are nonparallel. If they are all parallel, distinct lines have empty intersection, so the subfamily consists of a single line with a catalogued singleton.

At positive distance, choose closest points $x\in U$, $y\in V$. If either is a vertex, it is the intersection of two input lines. The other endpoint is either another vertex or is in the relative interior of an edge, ray or whole line. In the latter case the segment is perpendicular to the supporting input line, by varying that endpoint in either direction. An interior point of a two-dimensional polyhedron cannot occur at positive minimum distance. If neither endpoint is a vertex, the two supporting lines are both perpendicular to $xy$. Translate both endpoints together along those parallel lines while they remain on the same faces. Either a vertex is reached, reducing to the preceding case, or the two faces are whole parallel lines. In the latter case their catalogued common perpendicular has the same length and the endpoints lie in $U,V$. This also handles lower-dimensional polyhedra. Thus every feasible one-segment subset is contained in the incidence set of a catalogue segment. Conversely every catalogue segment passing the length check is a valid placement.

Represent incidences by bit masks. Delete masks contained in another mask, then decide whether at most $n$ remaining masks cover the universe. Branching on any uncovered line and trying every mask containing it exhausts the possibilities. Endpoints from a successful branch are an independently checkable rational witness.

## Use for the square

For input lines all meeting the square, an infeasible instance excludes all square barriers made of at most $n$ segments of length at most $h$, including disjoint robust barriers. Feasibility only certifies the supplied lines.

There is also a compactness converse for ordinary opacity with overlaps allowed. For fixed $n,h$, if there is no such square barrier, some finite list of rational interior secants is already infeasible. Otherwise enumerate a dense sequence of rational interior secants of the square and choose a witnessing family for each prefix. Pad with singleton segments to keep $n$ labels. Along a subsequence each label either has convergent endpoints or escapes to infinity in a limiting direction; in the latter case the bounded lengths force both endpoints to have the same limiting direction. Every listed secant nonparallel to all the finitely many escape directions eventually misses all escaping segments. Since it meets a segment from each sufficiently late family, it meets a bounded limit segment. Enumerate *all* rational interior secants so those remaining after deletion of finitely many directions are dense in line space. A line through the square missed by the finite compact union of surviving segments can be moved slightly to an interior secant and varied within an open set while retaining positive clearance. Density gives a contradiction. The converse supplies neither a bound on the requisite sample size nor a test uniform in $n$ or $h$.

Run the [exact solver](../tools/line_transversals.py) with a JSON list of triples $[a,b,c]$ representing $ax+by=c$.

```sh
echo '[[1,0,0],[1,0,3],[0,1,0],[0,1,4]]' | python3 tools/line_transversals.py 5 1
```

Here the segment joining opposite corners of a $3$-by-$4$ rectangle meets all four extended side lines at length $5$. Every single segment doing so has coordinate spans at least $3$ and $4$, giving infeasibility at any smaller length.

## A sample from the five-segment stage

On $[0,1]^2$, take the eight normals $(1,0),(0,1),(1,1),(1,-1),(2,1),(2,-1),(1,2),(1,-2)$. For each normal take the nine offsets dividing its square projection interval into eight equal parts, including both ends. The solver finds 65,911 distinct candidate masks for $h=1/2$. Five short segments hit all 72 lines. One rational witness has endpoints

| Segment | First endpoint | Second endpoint |
|---|---|---|
| 1 | $(0,0)$ | $(1/2,0)$ |
| 2 | $(25/24,23/24)$ | $(7/8,1/2)$ |
| 3 | $(-1/8,7/8)$ | $(3/8,7/8)$ |
| 4 | $(1,-1/8)$ | $(1,3/8)$ |
| 5 | $(3/4,7/8)$ | $(1/2,5/4)$ |

The square secant $60x-28y=31$ misses all five. This eliminates that 72-line family as a possible infeasibility certificate for the half-unit scale.

## Bounded endpoints and a sufficient five-segment mesh

The option `--box B` restricts both endpoints of each segment to $[-B,B]^2$, where $B$ is rational and nonnegative. Add the four side lines to the arrangement used to generate candidates and discard candidates whose endpoints lie outside the box. Only the original input lines contribute coverage bits. In the proof above, use $U\cap[-B,B]^2$ and $V\cap[-B,B]^2$. Their vertices and supporting face lines come from the augmented arrangement. At distance zero a single input line meeting the box contains a box-edge intersection or coincides with a box edge; in the latter case one can take a box corner. If $B=0$ only the singleton at the origin is available.

For the centered unit square, [five-segment localization](five-half-needle-localization.md) puts the midpoint of every segment in an ordinary barrier of five half-unit segments at distance less than $64$ from the origin. Its endpoints then lie in $[-65,65]^2$. Take $A=20000$ angular subdivisions and $J=320$ equispaced midpoint offsets per normal in the [rational mesh](rational-line-mesh.md). This gives exactly $4AJ=25{,}600{,}000$ secants.

Conversely, suppose that five segments of length **at most** $1/2$ with endpoints in $[-65,65]^2$ hit all those secants. For an arbitrary line meeting the square at $q$, choose a nearest grid normal $n'$ modulo sign, at angular distance at most $1/(2A)$ from its unit normal $n$. This follows from the two arctangent charts on $[-1,1]$ and their common chart endpoints. With this orientation, the nearest grid offset to $n'\cdot q$ has error at most $\sqrt2/(2J)$, since the square's projected width is at most $\sqrt2$. Some segment intersects that sampled line at $p$ in the box. We have $\|p-q\|\le(65+1/2)\sqrt2<93$, and hence
$$
|n\cdot(p-q)|\le\|n-n'\|\,\|p-q\|+|n'\cdot(p-q)|
\le \frac{93}{2A}+\frac{\sqrt2}{2J}<\frac1{220}.
$$
The last comparison follows already from $\sqrt2<99/70$. Apply the three-segment rectangle construction in the mesh proof to each sample segment with $\eta=1/220$. It turns these five segments into an opaque barrier with at most fifteen segments and summed length at most
$$
\frac52+\frac{30}{220}=\frac{29}{11}<\sqrt2+\frac{\sqrt6}{2}.
$$
Thus a feasible bounded mesh instance would itself disprove the classical conjecture. An infeasible instance excludes the five-half-unit stage by localization. In particular, an infeasibility certificate from any *subset* of the mesh suffices to exclude that stage. A feasible subset alone gives no such unrestricted conclusion. The larger dyadic scales in segment count remain after an infeasibility result.

The [mesh iterator](../tools/square_line_mesh.py) can stream these integer triples as JSON from the repository root:

```sh
PYTHONPATH=tools python3 - <<'PY' > half-unit-mesh.json
import json
from square_line_mesh import mesh_lines

print('[')
for i, line in enumerate(mesh_lines(20000, 320)):
    print((',' if i else '') + json.dumps(line))
print(']')
PY
python3 tools/line_transversals.py --box 65 1/2 5 half-unit-mesh.json
```

The generator streams the output. The exact catalogue solver loads its input and enumerates arrangement candidates, and the full instance is beyond a practical run with this implementation. The same solver accepts smaller rational secant lists for exclusion searches.
