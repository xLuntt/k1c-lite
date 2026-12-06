"""Read-only: groups Klipper's 'probe at X,Y is z=' console lines (Moonraker gcode_store) into calibration runs
(gap > 60 s starts a new run) and prints points and covered area per run."""
import json, os, re, time, urllib.request
d = json.load(urllib.request.urlopen(f"http://{os.environ['K1C_HOST']}:7125/server/gcode_store?count=1000", timeout=8))
runs, last = [], None
for e in d["result"]["gcode_store"]:
    m = re.search(r"probe at ([-\d.]+),([-\d.]+) is z=([-\d.]+)", e.get("message", ""))
    if not m: continue
    t = e["time"]
    if last is None or t - last > 60: runs.append([])
    runs[-1].append((t, float(m.group(1)), float(m.group(2))))
    last = t
for r in runs:
    xs = sorted({round(x) for _, x, _ in r}); ys = sorted({round(y) for _, _, y in r})
    print(f"{time.strftime('%H:%M:%S', time.localtime(r[0][0]))}  {len(r):3d} toques  grade {len(xs)}x{len(ys)}  "
          f"X {xs[0]}..{xs[-1]}  Y {ys[0]}..{ys[-1]}")
