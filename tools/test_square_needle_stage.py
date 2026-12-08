from ctypes import CDLL, c_char_p, c_void_p
from ctypes.util import find_library
from fractions import Fraction
from itertools import combinations
from math import comb
import unittest

from square_needle_stage import GEOMETRY, SQUARE, critical_assertions, smt_call, stage_count, stage_lines


def smt_number(value):
    q = Fraction(value)
    if q < 0:
        return f'(- {smt_number(-q)})'
    if q.denominator == 1:
        return str(q.numerator)
    return f'(/ {q.numerator} {q.denominator})'


def point(x, y):
    return (smt_number(x), smt_number(y))


def evaluate_with_z3(script):
    """Use optional system libz3 without requiring Python bindings."""
    z3 = CDLL(find_library('z3'))
    z3.Z3_mk_config.restype = c_void_p
    z3.Z3_mk_context.argtypes = [c_void_p]
    z3.Z3_mk_context.restype = c_void_p
    z3.Z3_del_config.argtypes = [c_void_p]
    z3.Z3_del_context.argtypes = [c_void_p]
    z3.Z3_eval_smtlib2_string.argtypes = [c_void_p, c_char_p]
    z3.Z3_eval_smtlib2_string.restype = c_char_p
    config = z3.Z3_mk_config()
    context = z3.Z3_mk_context(config)
    z3.Z3_del_config(config)
    try:
        return z3.Z3_eval_smtlib2_string(context, script.encode()).decode().strip()
    finally:
        z3.Z3_del_context(context)


class TestSquareNeedleStage(unittest.TestCase):
    def test_exact_count(self):
        self.assertEqual([stage_count(i) for i in range(7)], [2, 5, 10, 21, 42, 84, 168])
        # Independent dyadic root enclosures at a scale where binary floats lose bits.
        from math import isqrt
        for j in (8, 20, 55, 99, 150):
            p = 1 << (j + 20)
            a, b = isqrt(2 * p**2), isqrt(6 * p**2)
            lo, hi = (2*a + b) >> 21, (2*a + b + 3) >> 21
            self.assertEqual(lo, hi)
            self.assertEqual(stage_count(j), lo)
        with self.assertRaises(ValueError):
            stage_count(-1)

    def test_program_structure(self):
        stage = '\n'.join(stage_lines(1))
        self.assertIn('(set-logic QF_NRA)', stage)
        self.assertNotIn('(forall', stage)
        self.assertEqual(stage.count('(declare-const '), 20)
        self.assertEqual(stage.count('(assert (disjoint'), comb(5, 2))
        self.assertEqual(stage.count('; Critical line through'), comb(14, 2))
        self.assertNotIn('get-model', stage)
        self.assertEqual(list(stage_lines(1, get_model=True))[-1], '(get-model)')


@unittest.skipUnless(find_library('z3'), 'system libz3 unavailable')
class TestSmtGeometry(unittest.TestCase):
    def test_emitted_stage_zero(self):
        self.assertEqual(evaluate_with_z3('\n'.join(stage_lines(0))), 'unsat')

    def test_disjoint_including_collinear_and_touching(self):
        fixtures = [
            ((0, 0, 1, 1, 2, 2, 3, 3), True),
            ((0, 0, 2, 2, 1, 1, 3, 3), False),
            ((0, 0, 1, 1, 1, 1, 2, 0), False),
            ((0, 0, 2, 2, 0, 2, 2, 0), False),
            # Overlapping axis-aligned boxes, disjoint parallel segments.
            ((0, 0, 3, 3, 0, 1, 2, 3), True),
        ]
        parts = ['(set-logic QF_NRA)', GEOMETRY]
        for coordinates, expected in fixtures:
            pairs = [point(*coordinates[k:k+2]) for k in range(0, 8, 2)]
            test = smt_call('disjoint', *pairs)
            parts.append(f'(assert {test})' if expected else f'(assert (not {test}))')
        self.assertEqual(evaluate_with_z3('\n'.join(parts + ['(check-sat)'])), 'sat')

    def test_robust_versus_ordinary_boundary_opacity(self):
        edges = [
            (point(-4, -2), point(4, -2)),
            (point('-27/5', '-6/5'), point('-3/5', '26/5')),
            (point('27/5', '-6/5'), point('3/5', '26/5')),
        ]
        parts = ['(set-logic QF_NRA)', GEOMETRY]
        for a, b in edges:
            dx = f'(- {a[0]} {b[0]})'
            dy = f'(- {a[1]} {b[1]})'
            parts.append(f'(assert (= (+ (* {dx} {dx}) (* {dy} {dy})) 64))')
        for e1, e2 in combinations(edges, 2):
            parts.append(f'(assert {smt_call("disjoint", *e1, *e2)})')
        points = SQUARE + [v for e in edges for v in e]
        parts.extend(critical_assertions(points))
        self.assertEqual(evaluate_with_z3('\n'.join(parts + ['(check-sat)'])), 'sat')

        # Diagonals ending at corners cover Q in the ordinary sense but
        # miss a strict crossing on a supporting line; repeated points are valid.
        points = SQUARE + [SQUARE[0], SQUARE[2], SQUARE[1], SQUARE[3]]
        parts = ['(set-logic QF_NRA)', GEOMETRY, *critical_assertions(points), '(check-sat)']
        self.assertEqual(evaluate_with_z3('\n'.join(parts)), 'unsat')


if __name__ == '__main__':
    unittest.main()
