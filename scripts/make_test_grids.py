"""Write deterministic, synthetic .3ds fixtures to a new directory.

Run python3 scripts/make_test_grids.py scratch. Only the standard library
is required. Files are for the direct reader, with no acquisition data.
"""
import argparse
from pathlib import Path
import struct


def grid(nx, ny, pair):
    channels = ["Current (A)", "LIX (A)"]
    if pair:
        channels.extend(["Current [bwd] (A)", "LIX [bwd] (A)"])
    lines = [
        f'Grid dim="{nx} x {ny}"',
        f'Grid settings="1.2e-9;-1.2e-9;{nx*2e-10:.8g};{ny*4e-10:.8g};0"',
        'Sweep Signal="Bias (V)"', 'Fixed parameters="Sweep Start;Sweep End"',
        'Experiment parameters="X (m);Y (m);Z (m)"', '# Parameters (4 byte)=5',
        f'Experiment size (bytes)={20*len(channels)}', 'Points=5',
        'Channels="' + ";".join(channels) + '"',
        'Delay before measuring (s)=0.001', 'Experiment="Bias Spectroscopy"',
        'Start time="26.12.2026 00:00:00"', 'End time="26.12.2026 00:00:10"',
        'User="Synthetic"', 'Comment="Synthetic coordinate probe"',
        'Lock-in>Modulated signal="Bias (V)"', 'Lock-in>Amplitude=0.002',
        ':HEADER_END:', ''
    ]
    data = bytearray("\r\n".join(lines).encode("ascii"))
    for row in range(ny):
        for col in range(nx):
            p = row * nx + col
            x = (12 + 2*(col - (nx-1)/2))*1e-10
            y = (-12 + 4*(row - (ny-1)/2))*1e-10
            data.extend(struct.pack(">5f", -.004, .004, x, y, (1+p)*1e-10))
            current = [(1+p+.1*k)*1e-9 for k in range(5)]
            signal = [(51+p+.1*k)*2e-12 for k in range(5)]
            data.extend(struct.pack(">10f", *current, *signal))
            if pair:
                data.extend(struct.pack(">10f", *(i-.5e-9 for i in current),
                                        *(s+4e-12 for s in signal)))
    return data


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("directory", type=Path)
    folder = ap.parse_args().directory
    folder.mkdir(parents=True, exist_ok=False)
    for case, nx, ny, pair in [("uTall", 3, 5, False), ("uWide", 5, 3, False),
                               ("uLine", 5, 1, False), ("uPair", 3, 5, True)]:
        (folder / (case + ".3ds")).write_bytes(grid(nx, ny, pair))
