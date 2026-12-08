"""Rational certificate for the constant in square-lower-bound.md. Python 3."""

from fractions import Fraction as Q
from math import factorial


def trig_bounds(x, parity):
    """Two consecutive alternating sums enclosing sin (parity 1) or cos (0)."""
    assert 0 <= x <= 1 and parity in (0, 1)
    terms = [(-1) ** i * x ** (2 * i + parity) / factorial(2 * i + parity)
             for i in range(10)]
    return sum(terms), sum(terms[:-1])


def verify():
    if not __debug__:
        raise RuntimeError("Run without -O so that all certificate assertions execute.")
    t, v, k, z = map(Q, ("0.55639", "0.214060", "0.42043", "0.23222"))
    mu, c, m, d1 = map(Q, ("12.72", "0.42023", "0.063335", "0.3006"))
    target = Q("0.002207")
    # Bounds on R=1/sqrt(2); all endpoint arithmetic is rational.
    rlo, rhi = Q("0.7071067811865475"), Q("0.7071067811865476")
    assert 0 < 2 * rlo**2 < 1 < 2 * rhi**2
    assert Q(1, 2) < t < rlo and 0 < v < t
    assert 0 < z < Q(7, 10) < Q(3, 4) and 0 < k < Q(3, 4)

    szl, szu = trig_bounds(z, 1)
    czl, czu = trig_bounds(z, 0)
    cotlo, cothi = czl/szu, czu/szl
    assert cotlo > 1
    assert t*t + v*v + (cotlo-1)*rlo*(t+v) > cothi/2

    skl, sku = trig_bounds(k, 1)
    ckl, cku = trig_bounds(k, 0)
    assert 2*(t*skl - v*cku) >= m
    assert c*(rlo-t) >= m > 0

    # d=pi/4-k. sin d=R(cos k-sin k), cos d=R(cos k+sin k).
    sdlo, sdhi = rlo*(ckl-sku), rhi*(cku-skl)
    cdhi = rhi*(cku+sku)
    assert 0 < sdlo <= sdhi < 1
    assert mu+c*rlo-sdhi > 0
    assert (mu+c*rhi-sdlo)**2 + (c*rhi+cdhi)**2 <= mu**2
    assert c*cku <= mu*(1-cdhi)
    assert c*sku <= mu*sdlo

    # Exterior pieces serving at most one target interval.
    assert (mu+c*rhi)**2+(c*rhi)**2 <= (mu+d1)**2
    assert m*d1 <= 4*rlo*(1-trig_bounds(z/2, 0)[1])
    # Exterior pieces serving two target intervals have missing arc >= 0.7.
    assert m*c/rlo <= 4*rlo*(1-trig_bounds(Q(7, 20), 0)[1])
    assert target*(4*rhi+m*mu) < 2*m*m


if __name__ == "__main__":
    verify()
    print("Verified rational inequalities for the unrestricted lower bound 2.002207.")
