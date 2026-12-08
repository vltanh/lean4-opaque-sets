from fractions import Fraction as Q
from itertools import combinations, product
import unittest

from check_square import certify, check_opacity, read_segments, sqrt_bounds


class TestSquareBarrier(unittest.TestCase):
    def test_boundary_and_two_diagonals(self):
        corners = [(0, 0), (1, 0), (1, 1), (0, 1)]
        diagonals = [(corners[0], corners[2]), (corners[1], corners[3])]
        self.assertTrue(check_opacity(diagonals)['opaque'])
        self.assertTrue(check_opacity(list(zip(corners, corners[1:] + corners[:1])))['opaque'])

    def test_near_optimal_two_component_construction(self):
        p = (Q(211325, 10**6),) * 2
        branches = [(p, corner) for corner in [(0, 0), (1, 0), (0, 1)]]
        result = certify(branches + [((1, 1), (Q(1, 2), Q(1, 2)))])
        self.assertTrue(result['opaque'])
        self.assertFalse(result['strict_counterexample_certified'])
        lo, hi = map(Q, result['sum_length_bounds'])
        self.assertGreater(lo, Q('2.638958433764'))
        self.assertLess(hi, Q('2.638958433767'))

    def test_all_corner_edge_subsets_and_exact_missed_lines(self):
        corners = list(product(range(2), repeat=2))
        edges = list(combinations(corners, 2))
        for mask in range(1 << len(edges)):
            selected = [e for i, e in enumerate(edges) if mask & (1 << i)]
            result = check_opacity(selected)
            if result['opaque']:
                self.assertEqual({p for e in selected for p in e}, set(corners))
                continue
            a, b, c = result['missed_line_abc']
            def side(p):
                return a*p[0] + b*p[1] - c
            self.assertLess(min(map(side, corners)), 0)
            self.assertGreater(max(map(side, corners)), 0)
            self.assertTrue(all(side(p)*side(q) > 0 for p, q in selected))

    def test_empty_isolated_and_exterior(self):
        self.assertFalse(check_opacity([])['opaque'])
        self.assertFalse(check_opacity([((0, 0), (0, 0))])['opaque'])
        self.assertTrue(check_opacity([((-1, -1), (2, 2)), ((2, -1), (-1, 2))])['opaque'])

    def test_exact_enclosure_and_input(self):
        self.assertEqual(sqrt_bounds(Q(9, 4), 5), (Q(3, 2), Q(3, 2)))
        self.assertEqual(read_segments([[['0.25', 0], [1, '3/4']]])[0][0][0], Q(1, 4))


if __name__ == '__main__':
    unittest.main()
