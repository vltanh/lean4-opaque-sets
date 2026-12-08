"""Search one dyadic scale using finite rational secant certificates.

A negative result excludes this segment budget. A positive result supplies
a rational opaque set of length strictly below the classical construction.
A round limit returns unresolved when neither certificate was obtained.
"""

import argparse
from fractions import Fraction as Q
from itertools import product
import json
from math import ceil, floor

from check_square import certify, check_opacity, read_segments, sqrt_bounds
from line_transversals import primitive_line, solve
from square_line_mesh import stage_parameters


def split_centers(segments, count, ratio):
    centers = [((a[0]+b[0])/2, (a[1]+b[1])/2) for a, b in segments]
    radii2 = [x*x+y*y for x, y in centers]
    radius = 4
    for _ in range(count + 1):
        outer_radius = radius*ratio
        if all(d < radius**2 or d >= outer_radius**2 for d in radii2):
            return ([edge for d, edge in zip(radii2, segments) if d < radius**2],
                    [p for d, p in zip(radii2, centers) if d >= outer_radius**2])
        radius = outer_radius
    raise AssertionError('The number of occupied annuli exceeds the segment count.')


def rational_frames(segments, eta):
    """A connected three-segment frame ≤6 eta longer, reaching ≥.99 eta."""
    frames = []
    for p, q in segments:
        dx, dy = q[0]-p[0], q[1]-p[1]
        if dx == 0 and dy == 0:
            dx, dy = Q(1), Q(0)
        length2 = dx*dx + dy*dy
        bits = 12
        while True:
            upper = sqrt_bounds(length2, bits)[1]
            step = Q(199, 200) * eta / upper
            if step**2 * length2 > (Q(99, 100)*eta)**2:
                break
            bits *= 2
        ux, uy = step*dx, step*dy
        a, b = (p[0]-ux, p[1]-uy), (q[0]+ux, q[1]+uy)
        frames.append((a, b))
        for x, y in (a, b):
            frames.append(((x-uy, y+ux), (x+uy, y-ux)))
    return frames


def integer_gaps(low, high, blocked):
    first = low
    for left, right in sorted(blocked):
        if right < first or left > high:
            continue
        if left > first:
            yield first, left-1
        first = max(first, right+1)
    if first <= high:
        yield first, high


def nearest_safe_normal(direction, outer, angles):
    """Find a closest mesh normal outside all outer-center exclusions."""
    a, b = direction
    choices = set()
    radius = Q(9*angles, 4)
    for transpose in (False, True):
        low, high = (1-angles, angles-1) if transpose else (-angles, angles)
        blocked = []
        for x, y in outer:
            constant, slope = (angles*y, x) if transpose else (angles*x, y)
            if slope == 0:
                if abs(constant) <= radius:
                    blocked.append((low, high))
                continue
            endpoints = ((-radius-constant)/slope, (radius-constant)/slope)
            left, right = ceil(min(endpoints)), floor(max(endpoints))
            if left <= right:
                blocked.append((left, right))
        base, varying = (b, a) if transpose else (a, b)
        for left, right in integer_gaps(low, high, blocked):
            candidates = {left, right}
            if base:
                s = Q(angles*varying, base)
                candidates.update(k for k in (floor(s), ceil(s)) if left <= k <= right)
            for k in candidates:
                choices.add((k, angles) if transpose else (angles, k))
    if not choices:
        raise AssertionError('Every mesh normal was excluded.')
    return max(sorted(choices), key=lambda v: Q((v[0]*a+v[1]*b)**2, v[0]**2+v[1]**2))


def centered_chord_point(line):
    a, b, c = line
    corners = list(product((Q(-1, 2), Q(1, 2)), repeat=2))
    project = lambda p: a*p[0]+b*p[1]
    lo, hi = min(corners, key=project), max(corners, key=project)
    t = (c-project(lo))/(project(hi)-project(lo))
    if not 0 <= t <= 1:
        raise ValueError('The witness line misses the square.')
    return ((1-t)*lo[0]+t*hi[0], (1-t)*lo[1]+t*hi[1])


def mesh_offset_line(v, index, offset_steps):
    a, b = v
    return primitive_line((2*offset_steps*a, 2*offset_steps*b,
                           (2*index+1-offset_steps)*(abs(a)+abs(b))))


def round_witness(line, outer_centers, angles, offsets):
    a, b, _ = line
    nx, ny = nearest_safe_normal((a, b), outer_centers, angles)
    x, y = centered_chord_point(line)
    s = offsets*(nx*x+ny*y)/(abs(nx)+abs(ny)) + Q(offsets-1, 2)
    index = min(offsets-1, max(0, round(s)))
    return mesh_offset_line((nx, ny), index, offsets)


def search(stage, max_rounds=None):
    count, inverse_tolerance, ratio, offsets = stage_parameters(stage)
    h, eta = Q(1, 1 << stage), Q(1, inverse_tolerance)
    angles = 64*(count+1)*inverse_tolerance*ratio**count
    seeds = {(angles, 0), (0, angles), (angles, angles), (angles, -angles)}
    lines = {mesh_offset_line(v, i, offsets) for v in seeds
             for i in (0, offsets-1, (offsets-1)//2, offsets//2)}
    if max_rounds is not None and max_rounds < 0:
        raise ValueError('The round limit must be nonnegative.')
    rounds = 0
    while max_rounds is None or rounds < max_rounds:
        rounds += 1
        result = solve(sorted(lines), h, count)
        if not result['feasible']:
            return {'status': 'infeasible_at_this_scale', 'stage': stage, 'rounds': rounds,
                    'length_limit': str(h), 'segment_count': count,
                    'centered_certificate_lines': sorted(lines)}
        segments = read_segments(result['segments'])
        inner, outer = split_centers(segments, count, ratio)
        frames = rational_frames(inner, eta)
        shifted = [tuple((x+Q(1, 2), y+Q(1, 2)) for x, y in edge) for edge in frames]
        checked = check_opacity(shifted)
        if checked['opaque']:
            bits = 100 + 6*stage
            verification = certify(shifted, bits)
            if not verification['strict_counterexample_certified']:
                raise ArithmeticError('The repaired length could not be certified below the target.')
            return {'status': 'strict_counterexample', 'stage': stage, 'rounds': rounds,
                    'segments_for_unit_square': [[[str(x), str(y)] for x, y in e] for e in shifted],
                    'verification': verification}
        a, b, c = checked['missed_line_abc']
        line = round_witness((a, b, c-Q(a+b, 2)), outer, angles, offsets)
        nx, ny, t = line
        def side(p):
            return nx*p[0] + ny*p[1] - t
        if line in lines or any(side(p)*side(q) <= 0 for p, q in segments):
            raise ArithmeticError('The rounded line did not separate the candidate from the mesh.')
        for sx, sy in product((-1, 1), repeat=2):
            lines.add(primitive_line((sx*nx, sy*ny, t)))
            lines.add(primitive_line((sy*ny, sx*nx, t)))
    return {'status': 'unresolved', 'stage': stage, 'rounds': rounds,
            'line_count': len(lines)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage', type=int)
    parser.add_argument('--max-rounds', type=int,
                        help='return unresolved if this many rounds do not decide the stage')
    args = parser.parse_args()
    if args.stage < 0 or (args.max_rounds is not None and args.max_rounds < 0):
        parser.error('The stage and round limit must be nonnegative.')
    print(json.dumps(search(args.stage, args.max_rounds), indent=2))


if __name__ == '__main__':
    main()
