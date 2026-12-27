"""Check the documented reference values using only the Python standard library.

These independent checks use synthetic data only. They do not execute Igor
or parse a measurement.
"""
import cmath
from math import cos, exp, isclose, log, pi, sqrt
import struct

if __package__:
    from .make_test_grids import grid
else:
    from make_test_grids import grid


def check(value, reference, name, tolerance=1e-9):
    if not isclose(value, reference, rel_tol=tolerance, abs_tol=tolerance):
        raise ValueError(f"{name} returned {value}, expected {reference}")


def gaussian():
    # Numerically invert a centered 1D section of the separable Fourier mask.
    diameter = 40.0
    width = 2 * sqrt(log(2)) / diameter
    frequencies = [i * width / 100 for i in range(-800, 801)]
    weights = [exp(-(f / width) ** 2) for f in frequencies]

    def envelope(x):
        return sum(g * cos(2 * pi * f * x) for g, f in zip(weights, frequencies)) / sum(weights)

    left, right = 0.0, diameter
    for _ in range(54):
        mid = (left + right) / 2
        if envelope(mid) > 0.5:
            left = mid
        else:
            right = mid
    check(left + right, diameter / pi, "Gaussian FWHM")
    print(f"W = {diameter:g}, numerical FWHM = {left + right:.6f}")


def spectra():
    for energy, gap in [(0, 1), (0, 0), (0.25, 0), (-0.25, 0)]:
        width = 0.1
        z = complex(energy, -width)
        denominator = cmath.sqrt(z*z - gap*gap)
        empirical = (abs(z) / denominator).real
        dynes = abs((z / denominator).real)
        if energy == 0:
            check(empirical, 0, "empirical at zero energy")
            check(dynes, width / sqrt(width**2 + gap**2), "Dynes at zero energy")
        if gap == 0:
            check(empirical, abs(energy) / abs(z), "empirical at zero gap")
            check(dynes, 1, "Dynes at zero gap")
    print("Bare empirical and Dynes zero-energy and zero-gap limits passed")


def paired_sweeps():
    header, data = grid(3, 5, True).split(b":HEADER_END:\r\n", 1)
    amplitude = float(header.split(b"Lock-in>Amplitude=")[1].splitlines()[0])
    first = struct.unpack_from(">25f", data)
    for name, offset, scale, mean, difference in (
        ("Current", 5, 1e9, 0.75, 0.5), ("LIX", 10, 1e9 / amplitude, 52, -2)
    ):
        fwd = first[offset] * scale
        bwd = first[offset + 10] * scale
        check((fwd + bwd) / 2, mean, name + " mean", 1e-6)
        check(fwd - bwd, difference, name + " difference", 1e-6)
    print("uPair first voxel agrees with the documented mean and difference")


def c4_calibration():
    """Compare peak-to-peak and fundamental amplitudes over one full period."""
    # The third harmonic increases only QA's half range, so a swapped factor
    # or separate gains for the two orientations would change this result.
    x = [2*pi*i/8 for i in range(8)]
    y = [2*pi*j/10 for j in range(10)]
    image = [[4*cos(u) + cos(3*u) + 3*cos(v) for u in x] for v in y]

    def amplitudes(lines, phase):
        half_range = sum(max(row) - min(row) for row in lines) / (2*len(lines))
        component = sum(z*cmath.exp(-1j*t) for row in lines for z, t in zip(row, phase))
        lock_in = abs(component) / (len(lines)*len(phase))
        return half_range / lock_in, lock_in

    factor_a, a = amplitudes(image, x)
    factor_b, b = amplitudes(list(zip(*image)), y)
    gain = (factor_a + factor_b) / 2
    check(factor_a, 2.5, "C4 factor A")
    check(factor_b, 2, "C4 factor B")
    check(gain, 2.25, "C4 shared gain")
    check(gain*a, 4.5, "C4 calibrated A")
    check(gain*b, 3.375, "C4 calibrated B")
    print(f"C4 ideal full-period reference: factors {factor_a:g}, {factor_b:g}, gain {gain:g}")


if __name__ == "__main__":
    gaussian()
    spectra()
    paired_sweeps()
    c4_calibration()
