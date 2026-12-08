"""Rational projection certificate for an anchored five-segment square barrier."""
from fractions import Fraction as F
from itertools import combinations, product
from math import lcm

# These rational circle parameters determine the grid. Their values, not an
# approximation to any angles, are used in the certificate.
CORNER = [0, 50, 102, 155, 212, 274, 342, 420, 512]
FREE = [0, 25, 50, 76, 102, 128, 155, 183, 212, 242, 274, 307, 342, 380, 420, 464, 512]
NORMAL = [0, 17, 34, 50, 67, 85, 102, 119, 137, 155, 174, 193,
          212, 232, 252, 274, 296, 318, 342, 367, 393, 420, 449, 480, 512]
CORNERS = [(-1, -1), (1, -1), (1, 1), (-1, 1)]  # actual vertices are half of these


def direction(k):
    t = F(k, 512)
    return ((1-t*t)/(1+t*t), 2*t/(1+t*t))


def dot(p, q):
    return p[0]*q[0] + p[1]*q[1]


def turn(p):
    return -p[1], p[0]


def caps(parameters):
    """Rational triangle containing a closed arc in the first quadrant."""
    points = list(map(direction, parameters))
    for p, q in zip(points, points[1:]):
        denominator = 1 + dot(p, q)
        tip = ((p[0]+q[0])/denominator, (p[1]+q[1])/denominator)
        yield p, tip, q


def test_normals():
    first = [direction(k) for k in NORMAL[:-1]]
    return first + [turn(n) for n in first]


def corner_shadows(normals, length, error):
    all_corners = []
    for cx, cy in CORNERS:
        corner = []
        for cap in caps(CORNER):
            ends = [(F(cx, 2)-length*cx*x, F(cy, 2)-length*cy*y) for x, y in cap]
            ends.append((F(cx, 2), F(cy, 2)))
            spans = []
            for n in normals:
                offsets = [dot(n, end) for end in ends]
                slack = error * (abs(n[0]) + abs(n[1]))
                spans.append((min(offsets)-slack, max(offsets)+slack))
            corner.append(spans)
        all_corners.append(corner)
    return all_corners


def free_reaches(normals, length):
    first = list(caps(FREE))
    half_circle = first + [tuple(turn(p) for p in cap) for cap in first]
    return [[length*max(abs(dot(n, p)) for p in cap)/2 for n in normals]
            for cap in half_circle]


def required_span(spans, radius):
    """Hull of the uncovered part of [-radius,radius], or None."""
    position = -radius
    first = last = None
    for raw_low, raw_high in sorted(spans):
        low, high = max(-radius, raw_low), min(radius, raw_high)
        if low > high:
            continue
        if low > position:
            if first is None:
                first = position
            last = low
        position = max(position, high)
    if position < radius:
        if first is None:
            first = position
        last = radius
    if first is None:
        return None
    return first, last


def clip(poly, a, b, rhs):
    out = []
    for p, q in zip(poly, poly[1:]+poly[:1]):
        dp = a*p[0] + b*p[1] - rhs
        dq = a*q[0] + b*q[1] - rhs
        if dp <= 0:
            out.append(p)
        if (dp < 0 < dq) or (dq < 0 < dp):
            t = F(dp)/(dp-dq)
            out.append((p[0]+t*(q[0]-p[0]), p[1]+t*(q[1]-p[1])))
    return out


def center_bounds(required, reaches, normals):
    constraints = []
    for k, low, high in required:
        r = reaches[k]
        if high-low > 2*r:
            return None
        a, b = normals[k]
        constraints.extend([(a, b, low+r), (-a, -b, r-high)])
    return constraints


def verify(corner_length, free_length, error):
    normals = test_normals()
    radii = [(abs(a)+abs(b))/2 for a, b in normals]
    shadows = corner_shadows(normals, corner_length, error)
    free = free_reaches(normals, free_length)
    if any(abs(a*d-b*c) < F(1,32) for (a,b),(c,d) in combinations(normals,2)):
        raise ValueError('The normal grid violates the midpoint box bound.')
    if any(radius+reach >= 1 for reaches in free for radius, reach in zip(radii, reaches)):
        raise ValueError('A strip boundary exceeds the midpoint box bound.')
    # Give each direction its own common denominator to make repeated span
    # calculations integer-only. The rescaled inequalities are identical.
    for k, normal in enumerate(normals):
        values = list(normal) + [radii[k]] + [r[k] for r in free]
        for corner in shadows:
            for case in corner:
                values.extend(case[k])
        scale = lcm(*(q.denominator for q in values))
        normals[k] = tuple(int(x*scale) for x in normal)
        radii[k] = int(radii[k]*scale)
        for r in free:
            r[k] = int(r[k]*scale)
        for corner in shadows:
            for case in corner:
                case[k] = tuple(int(x*scale) for x in case[k])
    boxes = width_exclusions = center_exclusions = 0
    for indices in product(range(len(CORNER)-1), repeat=4):
        i, j, k, m = indices
        # Independent reflections in the horizontal and vertical axes
        # permute corners and preserve each local inward direction bin.
        if indices != min(indices, (j, i, m, k), (m, k, j, i), (k, m, i, j)):
            continue
        corner_box = [corners[k] for corners, k in zip(shadows, indices)]
        requirements = []
        for k, (spans, radius) in enumerate(zip(zip(*corner_box), radii)):
            interval = required_span(spans, radius)
            if interval is not None:
                requirements.append((k, *interval))
        for reaches in free:
            boxes += 1
            constraints = center_bounds(requirements, reaches, normals)
            if constraints is None:
                width_exclusions += 1
                continue
            # If two nonparallel strips occur, every vertex of their bounded
            # intersection has both coordinates bounded by 2/(1/32). With
            # just one parallel family, use a nearest feasible point to zero.
            poly = [(-64, -64), (64, -64), (64, 64), (-64, 64)]
            for a, b, rhs in constraints:
                poly = clip(poly, a, b, rhs)
                if not poly:
                    break
            if poly:
                raise ValueError('A box survived the required midpoint inequalities.')
            center_exclusions += 1
    return boxes, width_exclusions, center_exclusions


if __name__ == '__main__':
    for label, core, free, error in (
            ('anchored 13/25', F(13,25), F(13,25), F(0)),
            ('half segments in a 3/500 collar', F(1,2)+3*F(3,500), F(1,2), F(3,500))):
        boxes, widths, positions = verify(core, free, error)
        print(f'{label}: excluded {boxes} symmetry representatives, '
              f'{widths} by width and {positions} by midpoint position.', flush=True)
