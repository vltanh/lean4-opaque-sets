from itertools import product
import unittest

from line_transversals import primitive_line
from square_line_mesh import mesh_lines, stage_parameters


class TestSquareLineMesh(unittest.TestCase):
    def test_count_symmetries_and_interior(self):
        angles, offsets = 2, 3
        lines = {primitive_line(line) for line in mesh_lines(angles, offsets)}
        self.assertEqual(len(lines), 4 * angles * offsets)
        for a, b, c in lines:
            self.assertLess(2 * abs(c), abs(a) + abs(b))
            self.assertIn(primitive_line((a, b, 0)), lines)
            for sx, sy in product((-1, 1), repeat=2):
                self.assertIn(primitive_line((sx * a, sy * b, c)), lines)
                self.assertIn(primitive_line((sy * b, sx * a, c)), lines)

    def test_even_midpoints_and_parameters(self):
        lines = {primitive_line(line) for line in mesh_lines(1, 2)}
        self.assertIn((4, 0, 1), lines)
        self.assertIn((4, 0, -1), lines)
        self.assertFalse(any(c == 0 for a, b, c in lines))
        self.assertEqual(stage_parameters(0), (2, 4000, 384000, 16000))


if __name__ == '__main__':
    unittest.main()
