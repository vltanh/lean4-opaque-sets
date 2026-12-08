"""Emit the exact QF_NRA feasibility problem for disjoint equal-length needles.

Usage: python3 tools/square_needle_stage.py 1 > stage.smt2
Run the file with a solver supporting quantifier-free nonlinear real arithmetic.
With --get-model, the solver is also asked for the endpoints after check-sat;
a model is available only when the stage is satisfiable.

Stage j uses exactly floor(2**j * (sqrt(2) + sqrt(6)/2)) needles of length
2**(-j). The four square vertices are fixed. All needle endpoints are free
real variables. The number of critical line pairs is quadratic in the number
of needles, and the file size in atomic determinant tests is cubic.
"""

import argparse
from itertools import combinations
import sys


SQUARE = [('0', '0'), ('1', '0'), ('1', '1'), ('0', '1')]

GEOMETRY = """(define-fun abs-real ((x Real)) Real (ite (< x 0) (- x) x))
(define-fun orient ((ax Real) (ay Real) (bx Real) (by Real) (zx Real) (zy Real)) Real
  (- (* (- bx ax) (- zy ay)) (* (- by ay) (- zx ax))))
(define-fun before ((a Real) (b Real) (c Real) (d Real)) Bool
  (and (< a c) (< a d) (< b c) (< b d)))
(define-fun disjoint ((ax Real) (ay Real) (bx Real) (by Real)
                      (cx Real) (cy Real) (dx Real) (dy Real)) Bool
  (or (before ax bx cx dx) (before cx dx ax bx)
      (before ay by cy dy) (before cy dy ay by)
      (> (* (orient ax ay bx by cx cy) (orient ax ay bx by dx dy)) 0)
      (> (* (orient cx cy dx dy ax ay) (orient cx cy dx dy bx by)) 0)))"""


def stage_count(j):
    """Largest integer strictly below 2**j times the conjectured length."""
    if j < 0:
        raise ValueError("The stage must be a nonnegative integer.")
    scale = 1 << j
    low, high = 0, 3 * scale
    while high - low > 1:
        mid = (low + high) // 2
        # Lambda**2 = 7/2 + 2*sqrt(3). Test mid < scale*Lambda.
        residual = 2 * mid * mid - 7 * scale * scale
        if residual <= 0 or residual * residual < 48 * scale**4:
            low = mid
        else:
            high = mid
    return low


def smt_call(name, *points):
    return '(' + ' '.join([name, *(entry for point in points for entry in point)]) + ')'


def disjunction(terms):
    terms = list(terms)
    if not terms:
        return 'false'
    if len(terms) == 1:
        return terms[0]
    return '(or ' + ' '.join(terms) + ')'


def critical_assertions(points):
    """Check robust opacity using the square corners, then paired endpoints."""
    for i, j in combinations(range(len(points)), 2):
        a, b = points[i], points[j]
        distinct = f'(or (distinct {a[0]} {b[0]}) (distinct {a[1]} {b[1]}))'
        bindings = []
        signs = []
        for k, point in enumerate(points):
            if k == i or k == j:
                signs.append('0')
                continue
            name = f'd{k}'
            bindings.append(f'({name} {smt_call("orient", a, b, point)})')
            signs.append(name)
        positive_side = disjunction(f'(>= {value} 0)' for value in signs[:4])
        negative_side = disjunction(f'(<= {value} 0)' for value in signs[:4])
        # A generating endpoint itself lies on the line and cannot strictly cross.
        crossings = disjunction(
            f'(< (* {signs[k]} {signs[k+1]}) 0)'
            for k in range(4, len(points), 2)
            if i not in (k, k+1) and j not in (k, k+1)
        )
        yield f'; Critical line through points {i} and {j}'
        yield '(assert (let (' + ' '.join(bindings) + ')'
        yield f'  (=> (and {distinct} {positive_side} {negative_side}) {crossings})))'


def stage_lines(j, get_model=False):
    count = stage_count(j)
    scale = 1 << j
    yield f'; Dyadic stage {j}, {count} disjoint needles of length 1/{scale}.'
    yield '; Points 0..3 are the square corners; points 4,5 are needle 0, etc.'
    yield '(set-logic QF_NRA)'
    if get_model:
        yield '(set-option :produce-models true)'
    yield GEOMETRY
    points = list(SQUARE)
    for k in range(2 * count):
        point = (f'x{k}', f'y{k}')
        for coordinate in point:
            yield f'(declare-const {coordinate} Real)'
        points.append(point)
    needles = list(zip(points[4::2], points[5::2]))
    yield '; Each squared length is exactly the rational 1/scale^2.'
    for a, b in needles:
        dx, dy = f'(- {a[0]} {b[0]})', f'(- {a[1]} {b[1]})'
        yield f'(assert (= (* {scale**2} (+ (* {dx} {dx}) (* {dy} {dy}))) 1))'
    # Endpoint ordering and midpoint ordering only choose segment labels.
    for a, b in needles:
        yield f'(assert (<= {a[0]} {b[0]}))'
    for (a, b), (c, d) in zip(needles, needles[1:]):
        yield f'(assert (<= (+ {a[0]} {b[0]}) (+ {c[0]} {d[0]})))'
    if j == 1:
        yield '; Five half-unit midpoint disks, from paper/five-half-needle-localization.md.'
        for a, b in needles:
            tx = f'(- (+ {a[0]} {b[0]}) 1)'
            ty = f'(- (+ {a[1]} {b[1]}) 1)'
            yield f'(assert (< (+ (* {tx} {tx}) (* {ty} {ty})) 16384))'
    # Each diagonal projection strictly covers both extreme offsets. For each
    # needle |dx+dy|+|dx-dy| <= 2*length, hence count/scale > 2.
    yield '; Necessary strict width bounds for both square diagonals.'
    yield f'(assert (> {count} {2 * scale}))'
    for operator in ('+', '-'):
        widths = []
        for a, b in needles:
            dx, dy = f'(- {a[0]} {b[0]})', f'(- {a[1]} {b[1]})'
            widths.append(f'(abs-real ({operator} {dx} {dy}))')
        yield '(assert (> (+ ' + ' '.join(widths) + ') 2))'
    yield '; Strict separation of every pair of closed needles.'
    for (a, b), (c, d) in combinations(needles, 2):
        yield f'(assert {smt_call("disjoint", a, b, c, d)})'
    yield from critical_assertions(points)
    yield '(check-sat)'
    if get_model:
        yield '(get-model)'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage', type=int, help='nonnegative dyadic stage j')
    parser.add_argument('--get-model', action='store_true', help='also emit (get-model)')
    args = parser.parse_args()
    if args.stage < 0:
        parser.error('stage must be nonnegative')
    for line in stage_lines(args.stage, get_model=args.get_model):
        print(line)


if __name__ == '__main__':
    try:
        main()
    except BrokenPipeError:
        sys.exit(1)
