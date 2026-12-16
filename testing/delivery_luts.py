# Copied into the VFX skill package (testing/delivery_luts.py) for the delivery film, craft/the-bar.md section 5.
# The LUT names keep their Black Flash prefix; testing/delivery_film.ps1 uses bf_hlg_tiktok.cube.
# usage: python testing/delivery_luts.py <out dir> [N=65] [HLG gain=3.0]
"""Grade LUTs for the high-quality Black Flash master (client request, 2026-12-07: "highest studio quality possible in 1440p,
and hdr with vibrant colors").
Input of both LUTs: the Studio capture as full-range RGB (sRGB-encoded, BT.709 primaries).
  bf_sdr_vibrant.cube : SDR BT.709 out, the same grade (vibrance on the mid-saturated colours, a light S-curve)
  bf_hdr_pq2020.cube  : HDR10 out (BT.2020 primaries, PQ): the grade, linear light, 709 -> 2020, a small wide-gamut
                        push, SDR white at 203 nits (BT.2408), highlights expanded to 1000 nits (bright VFX cores and
                        flashes), PQ encoded
usage: python bf_hq_luts.py <out dir> [N=65]"""
import sys
import numpy as np

out = sys.argv[1]
N = int(sys.argv[2]) if len(sys.argv) > 2 else 65


def smoothstep(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def grade(rgb):
    """SDR grade on sRGB-encoded values: vibrance that leaves near-greys alone (the grey rigs stay grey) and lifts the
    sky and the mid-saturated colours most, a little global saturation, a light S-curve."""
    y = rgb @ np.array([0.2126, 0.7152, 0.0722])
    sat = rgb.max(axis=-1) - rgb.min(axis=-1)
    v = 0.42 * smoothstep(0.05, 0.22, sat) * (1 - sat) ** 1.2
    k = (1.06 + v)[..., None]
    c = y[..., None] + (rgb - y[..., None]) * k
    c = np.clip(c, 0, 1)
    c = c + 0.22 * c * (1 - c) * (2 * c - 1)  # S-curve: 0.25 -> 0.229, 0.75 -> 0.771
    return np.clip(c, 0, 1)


def srgb_to_lin(v):
    return np.where(v <= 0.04045, v / 12.92, ((v + 0.055) / 1.055) ** 2.4)


M709_2020 = np.array([[0.627404, 0.329283, 0.043313],
                      [0.069097, 0.919540, 0.011362],
                      [0.016391, 0.088013, 0.895595]])


def pq(nits):
    m1, m2 = 2610 / 16384, 2523 / 4096 * 128
    c1, c2, c3 = 3424 / 4096, 2413 / 4096 * 32, 2392 / 4096 * 32
    n = np.clip(nits / 10000.0, 0, 1) ** m1
    return ((c1 + c2 * n) / (1 + c3 * n)) ** m2


WHITE, PEAK = 203.0, 1000.0


def to_hdr(rgb):
    g = grade(rgb)
    lin = srgb_to_lin(g)                                    # 709 linear, SDR white = 1
    d = 0.5 * (lin @ np.array([0.2126, 0.7152, 0.0722])) + 0.5 * lin.max(axis=-1)
    f = 1 + (PEAK / WHITE - 1) * d ** 4                     # highlights only: d 0.5 -> 1.25x, 0.8 -> 2.6x, 1 -> 4.9x
    c = lin @ M709_2020.T                                   # 2020 linear
    y = c @ np.array([0.2627, 0.6780, 0.0593])
    c = np.clip(y[..., None] + (c - y[..., None]) * 1.08, 0, None)  # a small push into the wide gamut
    nits = np.minimum(c * WHITE * f[..., None], PEAK)
    return pq(nits)


HLG_PEAK, HLG_GAIN, HLG_KNEE = 1000.0, float(sys.argv[3]) if len(sys.argv) > 3 else 3.0, 0.65  # 2.2 measured too mild


def hlg_oetf(e):
    a, b, c = 0.17883277, 0.28466892, 0.55991073
    e = np.clip(e, 0, 1)
    return np.where(e <= 1 / 12, np.sqrt(3 * e), a * np.log(np.maximum(12 * e - b, 1e-12)) + c)


def to_hlg(rgb):
    """TikTok HDR (client review, 2026-12-07: TikTok showed no HDR brightness from the HDR10 file). HLG like an iPhone HDR clip,
    and the whole picture lifted into HDR (the "glow"): SDR white x HLG_GAIN (3.0 -> 609 nits), the bright VFX pushed
    further (d^4 term), a smooth roll from 65 % of the 1000-nit peak into the peak. Then the HLG inverse OOTF (1000-nit
    display, system gamma 1.2) and the HLG OETF: display nits -> scene light -> signal. Measured on the b12 film at 3.0:
    median 95-120 nits, sky and rigs 200-400, VFX cores 700-1000, 17-29 % of the frame above SDR white (2.2 gave 5-16 %)."""
    g = grade(rgb)
    lin = srgb_to_lin(g)
    d = 0.5 * (lin @ np.array([0.2126, 0.7152, 0.0722])) + 0.5 * lin.max(axis=-1)
    f = 1 + 2.0 * d ** 4                                    # white: 447 nits x 3 = 1341 raw -> about 950 after the roll
    c = lin @ M709_2020.T
    y = c @ np.array([0.2627, 0.6780, 0.0593])
    c = np.clip(y[..., None] + (c - y[..., None]) * 1.08, 0, None)
    n = c * WHITE * HLG_GAIN * f[..., None]
    k = HLG_KNEE * HLG_PEAK
    n = np.where(n > k, k + (HLG_PEAK - k) * (1 - np.exp(-(n - k) / (HLG_PEAK - k))), n)
    fd = n / HLG_PEAK                                       # display light, 1 = peak
    yd = fd @ np.array([0.2627, 0.6780, 0.0593])
    ys = np.power(np.maximum(yd, 1e-9), 1 / 1.2)            # inverse OOTF: Fd = Ys^(gamma-1) * Es
    es = np.where(yd[..., None] > 1e-9, fd / np.power(ys, 0.2)[..., None], 0)
    return hlg_oetf(es)


def write_cube(path, fn, title):
    r = np.linspace(0, 1, N)
    # .cube order: red changes fastest
    B, G, R = np.meshgrid(r, r, r, indexing="ij")
    rgb = np.stack([R, G, B], axis=-1).reshape(-1, 3)
    o = fn(rgb)
    with open(path, "w", newline="\n") as fh:
        fh.write('TITLE "%s"\nLUT_3D_SIZE %d\nDOMAIN_MIN 0 0 0\nDOMAIN_MAX 1 1 1\n' % (title, N))
        np.savetxt(fh, o, fmt="%.6f")
    print("wrote", path, o.min(axis=0).round(4), o.max(axis=0).round(4))


write_cube(out + r"\bf_sdr_vibrant.cube", grade, "Black Flash SDR vibrant")
write_cube(out + r"\bf_hdr_pq2020.cube", to_hdr, "Black Flash HDR10 PQ BT.2020")
write_cube(out + r"\bf_hlg_tiktok.cube", to_hlg, "Black Flash HLG BT.2020 TikTok glow")
# reference points (HLG signal 0.75 = 203 nits = SDR white on an HDR phone)
for name, c in (("black", [0, 0, 0]), ("mid grey", [0.46, 0.46, 0.46]), ("white", [1, 1, 1]), ("sky", [0.55, 0.75, 0.92]),
                ("vfx red", [1, 0.1, 0.15]), ("grey rig", [0.78, 0.8, 0.84])):
    a = np.array([c], dtype=float)
    print("%-9s sdr %s  hdr PQ %s  hlg %s" % (name, grade(a).round(3)[0], to_hdr(a).round(3)[0], to_hlg(a).round(3)[0]))
