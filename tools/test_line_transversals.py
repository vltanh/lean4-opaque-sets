from fractions import Fraction as Q
from itertools import combinations, product
import unittest

from line_transversals import line_masks, primitive_line, solve


class TestLineTransversals(unittest.TestCase):
    def assert_cover(self, lines, limit, count, feasible, box=None):
        result = solve(lines, limit, count, box)
        self.assertEqual(result['feasible'], feasible)
        if feasible:
            edges = [[tuple(map(Q, p)) for p in e] for e in result['segments']]
            self.assertLessEqual(len(edges), count)
            if box is not None:
                self.assertTrue(all(abs(v) <= Q(box) for e in edges for p in e for v in p))
            self.assertTrue(all((p[0]-q[0])**2 + (p[1]-q[1])**2 <= Q(limit)**2
                                for p, q in edges))
            for a, b, c in map(primitive_line, lines):
                self.assertTrue(any((a*p[0]+b*p[1]-c)*(a*q[0]+b*q[1]-c) <= 0
                                    for p, q in edges))
        else:
            self.assertNotIn('segments', result)

    def test_parallel_and_empty(self):
        lines = [(1, 0, i) for i in range(4)]
        self.assert_cover(lines, 1, 2, True)
        self.assert_cover(lines, '99/100', 3, False)
        self.assert_cover([], 0, 0, True)
        self.assert_cover([(1, 0, 9)], 0, 0, False)
        self.assert_cover([(1, 0, 9)], 0, 1, True)

    def test_vertex_to_edge(self):
        lines = [(1, 0, 0), (0, 1, 0), (1, 1, 3)]
        self.assert_cover(lines, 2, 1, False)
        self.assert_cover(lines, '11/5', 1, True)

    def test_vertex_to_vertex(self):
        lines = [(1, 0, 0), (1, 0, 3), (0, 1, 0), (0, 1, 4)]
        self.assert_cover(lines, 5, 1, True)
        self.assert_cover(lines, '499/100', 1, False)
        self.assert_cover(lines, 0, 2, True)

    def test_concurrency_scaling_and_bad_inputs(self):
        lines = [(1, 2, '1/2'), (2, 4, 1), (-4, -8, -2), (2, 0, 1), (0, 1, 0)]
        self.assert_cover(lines, 0, 1, True)
        self.assertEqual(solve(lines, 0, 1)['line_count'], 3)
        with self.assertRaises(ValueError):
            solve([(0, 0, 1)], 1, 1)
        with self.assertRaises(ValueError):
            solve([], -1, 0)

    def test_bounded_endpoints(self):
        # The perpendicular foot of the origin to the oblique line is outside
        # the box, but the line cuts off its top right corner.
        self.assert_cover([(1, 4, '9/2')], 0, 1, True, box=1)
        self.assert_cover([(1, 4, '11/2')], 5, 1, False, box=1)
        # The two lines intersect only outside the box. A clipped endpoint
        # at (1,0) and its perpendicular on x+y=2 give the wrong location;
        # the nearest feasible points are (1,0) and the box corner (1,1).
        self.assert_cover([(0, 1, 0), (1, 1, 2)], 1, 1, True, box=1)
        self.assert_cover([(0, 1, 0), (1, 1, 2)], '99/100', 1, False, box=1)
        self.assert_cover([(1, 0, '1/2'), (1, 0, '-1/2')], 1, 1, True, box='1/2')
        self.assert_cover([(1, 0, 0), (0, 1, 0)], 0, 1, True, box=0)
        self.assert_cover([(1, 0, 1)], 5, 1, False, box=0)
        with self.assertRaises(ValueError):
            solve([], 1, 0, box=-1)

    def test_grid_segments_have_dominating_candidates(self):
        lines = [(1, 0, 0), (1, 0, 1), (0, 1, 0), (1, 1, 1), (2, -1, 1),
                 (1, 2, 2), (2, 1, -1)]
        catalog = line_masks(lines, Q(3, 2))
        pts = list(product((Q(-1), Q(-1, 2), Q(0), Q(1, 2), Q(1)), repeat=2))
        for p, q in combinations(pts, 2):
            if (p[0]-q[0])**2 + (p[1]-q[1])**2 > Q(9, 4):
                continue
            mask = sum(1 << i for i, (a, b, c) in enumerate(lines)
                       if (a*p[0]+b*p[1]-c)*(a*q[0]+b*q[1]-c) <= 0)
            self.assertTrue(any(mask & candidate == mask for candidate in catalog))


if __name__ == '__main__':
    unittest.main()
