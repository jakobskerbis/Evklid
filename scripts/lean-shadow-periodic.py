"""Offline exact membership experiment, not the shared CAS worker."""
import sympy as sp


def in_affine_integer_family(point, expression, parameter):
    """True/False only when established exactly; None means no verdict.

    Inputs are trusted SymPy objects, not strings. Only real, closed,
    exact affine families a*k+b with k ranging over every integer.
    """
    if not isinstance(parameter, sp.Symbol) or parameter.is_integer is not True:
        return None
    if not all(isinstance(v, sp.Expr) for v in (point, expression)):
        return None
    if point.free_symbols or expression.free_symbols - {parameter}:
        return None
    if point.has(sp.Float) or expression.has(sp.Float):
        return None
    try:
        poly = sp.Poly(expression, parameter)
        if poly.degree() > 1:
            return None
        a, b = poly.nth(1), poly.nth(0)
        if any(v.is_real is not True or v.is_finite is not True for v in (a, b, point)):
            return None
        if a.is_zero is True:
            return sp.simplify(point-b).is_zero
        if a.is_zero is not False:
            return None
        return sp.simplify((point-b)/a).is_integer
    except (ValueError, TypeError, sp.PolynomialError, NotImplementedError):
        return None
