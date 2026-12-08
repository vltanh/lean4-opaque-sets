"""Exact rational certificate for the three-band weighted diagonal-cap proof."""
from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import combinations_with_replacement

R_LO = Q("0.7071067811865475")
R_HI = Q("0.7071067811865476")
BUDGET = Q("0.7690")
TARGET = Q("0.003012")


def unit(t):
    """Sine and cosine of an angle with rational half-angle tangent t."""
    return 2*t/(1+t*t), (1-t*t)/(1+t*t)


@dataclass(frozen=True)
class Band:
    start: Q
    end: Q
    half_tangent: Q
    mass: Q
    coefficient: Q
    boost: Q


def band(*decimal_strings):
    return Band(*map(Q, decimal_strings))


# The outer band ends at the true R. Integrating up to R_LO rounds its mass down.
BANDS = (
    band(".3900", ".4903", ".31919", ".01324", ".21687", "1.1840"),
    band(".4903", ".5795", ".24819", ".03079", ".37035", "1.0915"),
    Band(Q(".5795"), R_LO, Q(".16474"), Q(".06462"), Q(".52985"), Q(1)),
)


def last_integer(upper, passes):
    """Binary search on the integer grid. All witnesses are rechecked below."""
    lo, hi = 0, upper+1
    while hi-lo > 1:
        mid = (lo+hi)//2
        if passes(mid):
            lo = mid
        else:
            hi = mid
    return lo


def inner_angle(rise, run):
    """Half-angle tangent on a 1/100000 grid, rounded toward zero."""
    scale = 100000
    def allowed(i):
        t = Q(i, scale)
        return 2*t*run <= (1-t*t)*rise
    t = Q(last_integer(41420, allowed), scale)
    assert 0 <= t and t*t+2*t < 1
    assert 2*t*run <= (1-t*t)*rise
    return t


def slab_weight(layer, left, sk, ck):
    charge = layer.boost*layer.mass
    edge = (left*sk-layer.mass/2)/ck
    rise = left+edge-R_HI
    if rise <= 0:
        return Q(0)
    right_run, left_run = R_HI-left+edge, R_HI+left-edge
    assert right_run > 0 and left_run > 0
    right, left_angle = inner_angle(rise, right_run), inner_angle(rise, left_run)
    sa, ca = unit(right)
    sb, cb = unit(left_angle)
    mu = BUDGET/charge

    # Orientation-independent missing-arc estimate. The half angle is
    # atan(right)+atan(left_angle), bounded below by two alternating sums.
    d = right-right**3/3+left_angle-left_angle**3/3
    assert 0 <= d <= 1
    allowance = 4*R_LO*(d*d/2-d**4/24)/charge
    def uniform(f):
        return (mu+f*R_HI)**2+(f*R_HI)**2 <= (mu+allowance)**2

    scale = 100000
    largest = int(layer.coefficient*scale)
    initial = Q(last_integer(largest, lambda i: uniform(Q(i, scale))), scale)
    assert uniform(initial)
    # A rational choice of switch gives a signed lower support to the loss.
    # Only its range and the ensuing norm checks are needed for correctness.
    estimated = (2*R_LO*(sa-sb)-charge*initial*R_LO)/(2*(4*R_LO+BUDGET))
    switch = max(-left_angle, min(right, estimated))
    sz, cz = unit(switch)
    contacts = (((2*cz-ca-cb)/2, (sa-sb-2*sz)/2),
                ((sa+sb)/2, (cb-ca)/2))
    gamma_lo = BUDGET/(4*R_HI)
    def signed(f):
        for a, b in contacts:
            x, y = charge*f/4-a, charge*f/4-b
            if x > 0 or x*x+y*y+2*gamma_lo*x > 0:
                return False
        return True

    improved = Q(last_integer(largest, lambda i: signed(Q(i, scale))), scale)
    weight = max(initial, improved)
    assert 0 <= weight <= layer.coefficient
    assert uniform(weight) or signed(weight)
    return weight


def verify_band(layer):
    sk, ck = unit(layer.half_tangent)
    m, c, boost = layer.mass, layer.coefficient, layer.boost
    mu = BUDGET/(boost*m)
    assert 0 < sk < ck and sk*sk+ck*ck == 1
    sdlo, sdhi = R_LO*(ck-sk), R_HI*(ck-sk)
    cdhi = R_HI*(ck+sk)
    assert mu+c*R_LO-sdhi > 0
    assert (mu+c*R_HI-sdlo)**2+(c*R_HI+cdhi)**2 <= mu**2
    assert c*ck <= mu*(1-cdhi) and c*sk <= mu*sdlo

    end = R_HI if layer.end == R_LO else layer.end
    max_transverse = (end*sk-m/2)/ck
    assert 0 < max_transverse < BANDS[0].start
    assert boost == 1 or boost**2*(end**2+max_transverse**2) <= R_LO**2

    scale = 10000
    begin = int(layer.start*scale)
    assert Q(begin, scale) == layer.start
    edges = [Q(i,scale) for i in range(begin, int(layer.end*scale)+1)]
    if edges[-1] < layer.end:
        edges.append(layer.end)
    total = sum((hi-lo)*slab_weight(layer,lo,sk,ck) for lo,hi in zip(edges,edges[1:]))
    assert total >= m, f"insufficient mass in band {layer.start}: {float(total):.10f}"
    return total


def verify():
    if not __debug__:
        raise RuntimeError("Run without -O so all certificate assertions execute.")
    assert 0 < 2*R_LO**2 < 1 < 2*R_HI**2
    assert BANDS[-1].end == R_LO
    assert all(a.end == b.start for a,b in zip(BANDS,BANDS[1:]))
    assert all(0 < b.start < b.end and b.mass > 0 and b.coefficient > 0
               and b.boost >= 1 for b in BANDS)
    totals = [verify_band(b) for b in BANDS]

    def unit_charge(b):
        return b.boost*b.mass*b.coefficient
    far_angle = Q("0.35")
    far_loss = far_angle**2/2-far_angle**4/24
    assert max(map(unit_charge,BANDS))/R_LO <= 4*R_LO*far_loss
    # At a point serving both diagonal coordinates, the two normal fans share
    # a symmetric missing arc around an axial normal.
    for i,j in combinations_with_replacement(BANDS,2):
        rise = i.start+j.start-R_HI
        run = R_HI+abs(i.start-j.start)
        assert rise > 0
        half_tangent = inner_angle(rise,run)
        _, cosine = unit(half_tangent)
        assert unit_charge(i)+unit_charge(j) <= 4*R_LO*(1-cosine)

    numerator = 2*sum(b.boost*b.mass**2 for b in BANDS)
    assert numerator > TARGET*(4*R_HI+BUDGET)
    return totals


if __name__ == '__main__':
    areas = verify()
    print("Certified unrestricted lower bound 2.003012.")
    print("Lower bounds for the three diagonal masses (rounded down):",
          ", ".join(f"{int(a*10**8)/10**8:.8f}" for a in areas))
