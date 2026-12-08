from fractions import Fraction as Q
import unittest

from adaptive_square_lines import nearest_safe_normal, rational_frames, search
from line_transversals import solve


class TestAdaptiveSquareLines(unittest.TestCase):
    def test_normal_matches_full_small_grid(self):
        angles = 12
        grid = [(angles, k) for k in range(-angles, angles+1)]
        grid += [(k, angles) for k in range(1-angles, angles)]
        for outer in ([], [(Q(7), Q(2)), (Q(2), Q(-12))],
                      [(Q(20), Q(0)), (Q(0), Q(9))]):
            allowed = [(x, y) for x, y in grid if
                       all(4*abs(x*p+y*q) > 9*angles for p, q in outer)]
            for a, b in ((1, 0), (0, 1), (3, 8), (12, -7), (-15, -1)):
                def score(v):
                    x, y = v
                    return Q((a*x+b*y)**2, x*x+y*y)
                chosen = nearest_safe_normal((a, b), outer, angles)
                self.assertIn(chosen, allowed)
                self.assertEqual(score(chosen), max(map(score, allowed)))

    def test_rational_repair_frame(self):
        eta = Q(1, 31)
        for p, q in (((Q(0), Q(0)), (Q(0), Q(0))),
                     ((Q(1, 3), Q(-1, 7)), (Q(-2, 19), Q(3, 8)))):
            axis, left, right = rational_frames([(p, q)], eta)
            ux, uy = p[0]-axis[0][0], p[1]-axis[0][1]
            radius2 = ux*ux + uy*uy
            self.assertGreater(radius2, (Q(99, 100)*eta)**2)
            self.assertLess(radius2, eta**2)
            for cross, end in ((left, axis[0]), (right, axis[1])):
                self.assertEqual(tuple((a+b)/2 for a, b in zip(*cross)), end)
                vx, vy = cross[0][0]-end[0], cross[0][1]-end[1]
                self.assertEqual(ux*vx+uy*vy, 0)
                self.assertEqual(vx*vx+vy*vy, radius2)

    def test_infeasibility_certificates_and_round_limit(self):
        self.assertEqual(search(0, max_rounds=0)['status'], 'unresolved')
        result = search(0, max_rounds=3)
        self.assertEqual(result['status'], 'infeasible_at_this_scale')
        replay = solve(result['centered_certificate_lines'], Q(1), 2)
        self.assertFalse(replay['feasible'])


if __name__ == '__main__':
    unittest.main()
