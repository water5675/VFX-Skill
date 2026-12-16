"""Brightness of an HLG video in display nits, as a phone at 1000 nits would show it (`craft/the-bar.md` section 5).

    python testing/hlg_nits.py <video.mov> [t1 t2 ...]      times in seconds, default 2 5 8

Per time: median, p90, p99 and max luminance in nits, and the share of the frame above SDR white (203 nits).
The Storm Eye se5d TikTok film measured median 163-185, p99 985, 43-47 % above 203.
Needs ffmpeg (with zscale) and numpy.
"""
import json
import subprocess
import sys

import numpy as np

video = sys.argv[1]
times = [float(t) for t in sys.argv[2:]] or [2.0, 5.0, 8.0]

probe = json.loads(subprocess.run(
    ["ffprobe", "-v", "error", "-select_streams", "v:0", "-show_entries", "stream=width,height", "-of", "json", video],
    capture_output=True, check=True).stdout)["streams"][0]
w, h = probe["width"], probe["height"]

for t in times:
    raw = subprocess.run(
        ["ffmpeg", "-v", "error", "-ss", str(t), "-i", video, "-frames:v", "1", "-vf",
         "zscale=tin=arib-std-b67:min=2020_ncl:pin=2020:rin=limited:t=linear:npl=1000:p=2020,format=gbrpf32le",
         "-f", "rawvideo", "-"], capture_output=True, check=True).stdout
    g, b, r = np.frombuffer(raw, dtype=np.float32).reshape(3, h, w)  # planar G, B, R
    y = (0.2627 * r + 0.6780 * g + 0.0593 * b) * 1000.0
    p = np.percentile(y, [50, 90, 99])
    print(f"t={t:g}s nits median {p[0]:.0f} p90 {p[1]:.0f} p99 {p[2]:.0f} max {y.max():.0f}; "
          f"above SDR white (203): {100 * (y > 203).mean():.0f}%")
