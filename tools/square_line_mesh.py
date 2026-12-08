"""Report one dyadic rational line mesh or stream its secants as a JSON array.

Coordinates use the centered unit square. The output triples represent ax+by=c.
By default only the size is reported. The --emit option requests the entire
mesh, whose size already makes full enumeration impractical at small stages.
"""

import argparse
from itertools import chain
import json
import sys

from square_needle_stage import stage_count


def mesh_lines(angular_steps, offset_steps):
    """Yield integer equations for all distinct directions and midpoint offsets."""
    if angular_steps < 1 or offset_steps < 1:
        raise ValueError("Both subdivision counts must be positive.")
    a = angular_steps
    normals = chain(((a, k) for k in range(-a, a + 1)),
                    ((k, a) for k in range(1 - a, a)))
    for nx, ny in normals:
        width = abs(nx) + abs(ny)
        for index in range(offset_steps):
            offset = (2 * index + 1 - offset_steps) * width
            yield (2 * offset_steps * nx, 2 * offset_steps * ny, offset)


def stage_parameters(stage):
    """Return n, the reciprocal tolerance, the annulus ratio and the offset count."""
    count = stage_count(stage)
    inverse_tolerance = 2000 * count * (1 << (4 * stage))
    annulus_ratio = 48 * count * inverse_tolerance
    offset_steps = 4 * inverse_tolerance
    return count, inverse_tolerance, annulus_ratio, offset_steps


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage', type=int, help='nonnegative dyadic scale index')
    parser.add_argument('--emit', action='store_true',
                        help='stream the complete JSON array instead of its size')
    args = parser.parse_args()
    if args.stage < 0:
        parser.error('stage must be nonnegative')
    count, inverse_tolerance, ratio, offsets = stage_parameters(args.stage)
    # R_n = 4 M^n, and A = 16(n+1) R_n / eta.
    base = 64 * (count + 1) * inverse_tolerance
    if args.emit:
        angles = base * ratio**count
        points = mesh_lines(angles, offsets)
        print('[')
        print(json.dumps(next(points)), end='')
        for line in points:
            print(',\n' + json.dumps(line), end='')
        print('\n]')
        return

    # Keep the count in exact factored form for large stages, without expanding
    # an integer potentially much larger than the stage description itself.
    multiplier = 4 * offsets * base
    report = {'stage': args.stage, 'needle_count': count,
              'offset_steps': offsets, 'line_count_factored': {
                  'multiplier': multiplier, 'base': ratio, 'exponent': count}}
    if count * ratio.bit_length() + multiplier.bit_length() <= 3500:
        report['line_count'] = multiplier * ratio**count
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    try:
        main()
    except BrokenPipeError:
        sys.exit(1)
