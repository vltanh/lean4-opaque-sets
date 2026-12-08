"""Exact four-segment template check for five-half-needle-localization.md."""
from fractions import Fraction
from itertools import combinations, permutations, product


NORMALS = ((1, 0), (0, 1), (1, 1), (1, -1), (1, 2), (1, -2),
           (2, 1), (2, -1), (3, 1), (3, -1), (1, 3), (1, -3))


def templates():
    """Scaled by four, with the four x+y ranks in increasing order."""
    for order in permutations(range(4)):
        for horizontal in product((False, True), repeat=4):
            segments = []
            for i, j in enumerate(order):
                x, y = i - j, i + j - 3
                dx, dy = (1, 0) if horizontal[i] else (0, 1)
                segments.append(((x-dx, y-dy), (x+dx, y+dy)))
            yield segments


def clearance(segments, normal):
    """Half a largest projection gap inside Q, in original sup-norm units."""
    a, b = normal
    norm1 = abs(a) + abs(b)
    radius = 2 * norm1  # Q scaled by 4 is [-2,2]^2
    spans = sorted(sorted(a*x + b*y for x, y in edge) for edge in segments)
    end = -radius
    gap = 0
    for low, high in spans:
        gap = max(gap, min(radius, low) - end)
        end = max(end, high)
        if end >= radius:
            break
    gap = max(gap, radius-end)
    return Fraction(gap, 8 * norm1)


def separated(left, right):
    a, b = left
    c, d = right
    return 2*(a*d - b*c)**2 >= (a*a + b*b)*(c*c + d*d)


def verify():
    pairs = [(i, j) for i, j in combinations(range(len(NORMALS)), 2)
             if separated(NORMALS[i], NORMALS[j])]
    worst = None
    count = 0
    for segments in templates():
        gaps = [clearance(segments, normal) for normal in NORMALS]
        best = max(min(gaps[i], gaps[j]) for i, j in pairs)
        if best < Fraction(1, 16):
            raise ValueError(f'Failed template: {segments}')
        worst = best if worst is None else min(worst, best)
        count += 1
    if count != 384:
        raise ValueError(f'Unexpected template count: {count}')
    return count, worst


if __name__ == '__main__':
    count, clearance_found = verify()
    print(f'Checked {count} templates. Minimum certified clearance: {clearance_found}.')
