"""Decide if n closed segments of length at most h can hit a finite rational line set.

Input is a JSON list of triples [a,b,c] representing ax+by=c. Integers, decimal
strings and fraction strings are accepted. A feasible answer includes rational
endpoints. The search allows arbitrary locations, intersections and singleton
segments. The optional --box B bounds both endpoint coordinates by B in
absolute value. An infeasible answer exhausts all permitted real placements.
"""

import argparse
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
import json
from math import gcd, lcm
import sys


def primitive_line(raw):
    if len(raw) != 3 or any(type(v) not in (int, str, Fraction) for v in raw):
        raise ValueError("Each line needs three rational coefficients.")
    values = list(map(Fraction, raw))
    scale = lcm(*(v.denominator for v in values))
    a, b, c = (int(v * scale) for v in values)
    if not (a or b):
        raise ValueError("A line must have a nonzero normal.")
    divisor = gcd(a, b, c)
    if (a or b) < 0:
        divisor = -divisor
    return a // divisor, b // divisor, c // divisor


def point(x, y, w):
    divisor = gcd(x, y, w)
    if w < 0:
        divisor = -divisor
    return x // divisor, y // divisor, w // divisor


def intersection(first, second):
    a, b, c = first
    d, e, f = second
    w = a*e - b*d
    if w:
        return point(c*e - b*f, a*f - c*d, w)
    return None


def projection(p, line):
    x, y, w = p
    a, b, c = line
    norm = a*a + b*b
    signed = a*x + b*y - c*w
    return point(x*norm - a*signed, y*norm - b*signed, w*norm)


def line_masks(lines, limit, box=None):
    """Map each realizable catalog mask to one segment, using homogeneous points."""
    limit = Fraction(limit)
    if limit < 0:
        raise ValueError("The length limit must be nonnegative.")
    if box is not None:
        box = Fraction(box)
        if box < 0:
            raise ValueError("The box radius must be nonnegative.")
    top, bottom = limit.numerator, limit.denominator
    generators = list(lines)
    if box is not None:
        generators.extend((primitive_line((a, b, sign*box)))
                          for a, b in ((1, 0), (0, 1)) for sign in (-1, 1))
        generators = list(dict.fromkeys(generators))

    def allowed(p):
        return (box is None or
                max(abs(p[0]), abs(p[1])) * box.denominator <= p[2] * box.numerator)

    all_lines = (1 << len(lines)) - 1
    catalog = {}

    @lru_cache(maxsize=None)
    def sides(p):
        x, y, w = p
        positive = negative = 0
        for index, (a, b, c) in enumerate(lines):
            side = a*x + b*y - c*w
            if side > 0:
                positive |= 1 << index
            elif side < 0:
                negative |= 1 << index
        return positive, negative

    def offer(p, q):
        if not (allowed(p) and allowed(q)):
            return
        x, y, w = p
        u, v, z = q
        if bottom**2 * ((x*z - u*w)**2 + (y*z - v*w)**2) > (top*w*z)**2:
            return
        pos, neg = sides(p)
        pos2, neg2 = sides(q)
        mask = all_lines ^ ((pos & pos2) | (neg & neg2))
        if mask:
            catalog.setdefault(mask, (p, q))

    origin = (0, 0, 1)
    if box == 0:
        offer(origin, origin)
        return catalog
    feet = [projection(origin, line) for line in generators]
    for p in feet:
        offer(p, p)
    vertices = set()
    for i, j in combinations(range(len(generators)), 2):
        vertex = intersection(generators[i], generators[j])
        if vertex is None:
            offer(feet[i], feet[j])
        elif allowed(vertex):
            vertices.add(vertex)

    bins = defaultdict(list)
    for p in sorted(vertices):
        x, y, w = p
        offer(p, p)
        if not top:
            continue
        # Only neighboring h-by-h cells can contain a pair at distance <=h.
        bx, by = x*bottom // (w*top), y*bottom // (w*top)
        for dx, dy in product(range(-1, 2), repeat=2):
            for q in bins.get((bx+dx, by+dy), ()):
                offer(p, q)
        bins[bx, by].append(p)
        for line in generators:
            a, b, c = line
            signed = a*x + b*y - c*w
            if (signed*bottom)**2 <= (top*w)**2 * (a*a+b*b):
                offer(p, projection(p, line))
    return catalog


def set_cover(catalog, line_count, budget):
    """Return up to budget catalog masks covering every line, or None."""
    masks = sorted(catalog, key=int.bit_count, reverse=True)
    by_line = [[] for _ in range(line_count)]
    # Only maximal masks are needed. Compare against retained supersets of a
    # rare line in the candidate to avoid scanning the whole catalog.
    for mask in masks:
        active = [i for i in range(line_count) if mask & (1 << i)]
        column = min((by_line[i] for i in active), key=len)
        if any((larger & mask) == mask for larger in column):
            continue
        for i in active:
            by_line[i].append(mask)

    failed = {}

    def search(needed, slots):
        if not needed:
            return []
        if not slots or failed.get(needed, -1) >= slots:
            return None
        active = [i for i in range(line_count) if needed & (1 << i)]
        choices = min((by_line[i] for i in active), key=len)
        distinct = {}
        for mask in choices:
            rest = needed & ~mask
            if not rest:
                return [mask]
            distinct.setdefault(rest, mask)
        if slots > 1:
            for rest in sorted(distinct, key=int.bit_count):
                tail = search(rest, slots-1)
                if tail is not None:
                    return [distinct[rest], *tail]
        failed[needed] = slots
        return None

    return search((1 << line_count) - 1, budget)


def solve(raw_lines, limit, segment_count, box=None):
    if not isinstance(raw_lines, (tuple, list)):
        raise ValueError("Expected a list of lines.")
    if type(segment_count) is not int or segment_count < 0:
        raise ValueError("The segment budget must be a nonnegative integer.")
    lines = list(dict.fromkeys(primitive_line(line) for line in raw_lines))
    catalog = line_masks(lines, limit, box)
    cover = set_cover(catalog, len(lines), segment_count)
    result = {'feasible': cover is not None, 'line_count': len(lines),
              'catalog_masks': len(catalog)}
    if box is not None:
        result['box'] = str(Fraction(box))
    if cover is not None:
        result['segments'] = [[[str(Fraction(x, w)), str(Fraction(y, w))]
                               for x, y, w in catalog[mask]] for mask in cover]
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('length', type=Fraction, help='maximum segment length')
    parser.add_argument('count', type=int, help='maximum number of segments')
    parser.add_argument('input', nargs='?', type=argparse.FileType('r'), default=sys.stdin)
    parser.add_argument('--box', type=Fraction,
                        help='bound both coordinates of every endpoint to [-B,B]')
    args = parser.parse_args()
    try:
        print(json.dumps(solve(json.load(args.input, parse_float=str),
                               args.length, args.count, args.box), indent=2))
    except (TypeError, ValueError, ZeroDivisionError) as exc:
        parser.error(str(exc))


if __name__ == '__main__':
    main()
