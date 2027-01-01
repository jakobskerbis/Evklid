import importlib.util
import pathlib
import unittest
import sympy as sp

spec = importlib.util.spec_from_file_location('periodic', pathlib.Path(__file__).with_name('lean-shadow-periodic.py'))
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
k = sp.Symbol('k', integer=True)
p = sp.pi

class Tests(unittest.TestCase):
    def test_sin_3x(self):
        self.assertEqual(sp.sin(3*5*p), 0)
        self.assertIs(m.in_affine_integer_family(5*p, k*p/3, k), True)
        self.assertIs(m.in_affine_integer_family(5*p, 2*k*p/3, k), False)
    def test_large_positive_negative(self):
        for n in (1000000, -1000000):
            self.assertIs(m.in_affine_integer_family(n*p/3, k*p/3, k), True)
    def test_offset(self):
        self.assertIs(m.in_affine_integer_family(31*p/2, p/2+k*p, k), True)
        self.assertIs(m.in_affine_integer_family(31*p/2, k*p, k), False)
    def test_constant(self):
        self.assertIs(m.in_affine_integer_family(p, p, k), True)
        self.assertIs(m.in_affine_integer_family(2*p, p, k), False)
        self.assertIs(m.in_affine_integer_family(sp.S.Zero, sp.S.Zero, k), True)
    def test_unsupported(self):
        x=sp.Symbol('x')
        for point, expr, var in [(p,k**2*p,k),(sp.Float(1),k,k),(p,x+k,k),(x,k,k),(p,x,x),(sp.oo,k,k),(sp.I,k,k)]:
            self.assertIsNone(m.in_affine_integer_family(point,expr,var))

if __name__ == '__main__':
    unittest.main()
