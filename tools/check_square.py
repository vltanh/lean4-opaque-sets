"""Verify a finite rational segment barrier for [0,1]^2 using exact arithmetic.

Input is a JSON array of [[x1,y1],[x2,y2]] segments. Use integers or quoted
fractions/decimals as coordinates. Output includes a missed line ax+by=c, or
an opacity certificate summary and bounds on the sum of the segment lengths.
"""

import argparse
from fractions import Fraction as Q
from itertools import combinations
import json
from math import gcd, isqrt, lcm
import sys


DIAGONALS = [((0, 0), (1, 1)), ((1, 0), (0, 1))]


def read_segments(value):
    def point(pair):
        if not isinstance(pair, list) or len(pair) != 2:
            raise ValueError('Each endpoint must contain two rational coordinates.')
        if any(type(x) not in (str, int) for x in pair):
            raise ValueError('Use integers or quoted rational coordinates.')
        return tuple(map(Q, pair))

    if not isinstance(value, list):
        raise ValueError('Expected an array of segments.')
    result = []
    for edge in value:
        if not isinstance(edge, list) or len(edge) != 2:
            raise ValueError('Each segment must contain two endpoints.')
        result.append((point(edge[0]), point(edge[1])))
    return result


def between_events(values):
    events = sorted(set(values))
    if not events:
        yield Q(0)
        return
    yield events[0] - 1
    for left, right in zip(events, events[1:]):
        yield (left + right) / 2
    yield events[-1] + 1


def uncovered_offset(intervals):
    covered_to = Q(0)
    for left, right in sorted(intervals):
        if right < covered_to:
            continue
        if left > covered_to:
            return (covered_to + min(left, Q(1))) / 2
        covered_to = max(covered_to, right)
        if covered_to >= 1:
            return None
    return (covered_to + 1) / 2


def integer_line(a, b, c):
    scale = lcm(*(x.denominator for x in (a, b, c)))
    terms = [int(x * scale) for x in (a, b, c)]
    divisor = gcd(*terms)
    if next(t for t in terms if t) < 0:
        divisor = -divisor
    return [t // divisor for t in terms]


def check_opacity(segments):
    checked = 0
    for u, v in DIAGONALS:
        dx, dy = v[0] - u[0], v[1] - u[1]
        norm2 = dx * dx + dy * dy

        def coordinates(p):
            x, y = p[0] - u[0], p[1] - u[1]
            return ((dx * x + dy * y) / Q(norm2), (dx * y - dy * x) / Q(norm2))

        edges = [(coordinates(p), coordinates(q)) for p, q in segments]
        forms = {(Q(0), Q(0)), (Q(1), Q(0))}
        forms.update(endpoint for edge in edges for endpoint in edge)
        events = {(x1 - x0) / (y0 - y1)
                  for (x0, y0), (x1, y1) in combinations(forms, 2) if y0 != y1}
        for s in between_events(events):
            checked += 1
            intervals = [sorted((x0 + s * y0, x1 + s * y1))
                         for (x0, y0), (x1, y1) in edges]
            t = uncovered_offset(intervals)
            if t is not None:
                a, b = dx - s * dy, dy + s * dx
                c = a * u[0] + b * u[1] + norm2 * t
                return {'opaque': False, 'slope_slabs_checked': checked,
                        'missed_line_abc': integer_line(a, b, c)}
    return {'opaque': True, 'slope_slabs_checked': checked}


def sqrt_bounds(value, bits):
    scale = 1 << bits
    scaled = value * (scale * scale)
    k = isqrt(scaled.numerator // scaled.denominator)
    lower = Q(k, scale)
    return lower, lower if lower * lower == value else Q(k + 1, scale)


def certify(segments, bits=100):
    if bits < 1:
        raise ValueError('bits must be positive.')
    result = check_opacity(segments)
    low = high = Q(0)
    for (x0, y0), (x1, y1) in segments:
        lo, hi = sqrt_bounds((x1 - x0)**2 + (y1 - y0)**2, bits)
        low, high = low + lo, high + hi
    target_low = sqrt_bounds(Q(2), bits)[0] + sqrt_bounds(Q(3, 2), bits)[0]
    result.update(sum_length_bounds=[str(low), str(high)],
                  strict_counterexample_certified=result['opaque'] and high < target_low)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input', nargs='?', type=argparse.FileType('r'), default=sys.stdin)
    parser.add_argument('--bits', type=int, default=100,
                        help='binary precision for rigorous length bounds (default 100)')
    args = parser.parse_args()
    try:
        segments = read_segments(json.load(args.input, parse_float=str))
        print(json.dumps(certify(segments, args.bits), indent=2))
    except (ValueError, ZeroDivisionError) as exc:
        parser.error(str(exc))


if __name__ == '__main__':
    main()
