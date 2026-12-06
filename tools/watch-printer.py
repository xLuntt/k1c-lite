"""Listen-only differential capture for ticket v2/20: every :9999 field that changes + Klipper toolhead/mesh/idle
every 2 s, with timestamps. Sends nothing to the printer (Klipper is only queried read-only over HTTP)."""
import json, os, socket, sys, threading, time, urllib.request
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from k1c_ws import connect, read_json
H = os.environ["K1C_HOST"]; END = time.time() + float(sys.argv[1] if len(sys.argv) > 1 else 1200)
NOISY = {"curPosition", "nozzleTemp", "bedTemp0", "boxTemp", "printJobTime", "printLeftTime", "printProgress",
         "usedMaterialLength", "realTimeSpeed", "realTimeFlow", "layer", "TotalLayer", "pressureAdvance", "smoothTime"}
def log(*a): print(time.strftime("%H:%M:%S"), *a, flush=True)
def klipper():
    last = None
    while time.time() < END:
        try:
            st = json.load(urllib.request.urlopen(f"http://{H}:7125/printer/objects/query?bed_mesh&print_stats&idle_timeout&toolhead=position", timeout=4))["result"]["status"]
            p = st["toolhead"]["position"]; bm = st["bed_mesh"]
            cur = f"K {st['print_stats']['state']} idle={st['idle_timeout']['state']} mesh={bm.get('profile_name')!r}/{len(bm.get('probed_matrix') or [])} pos={p[0]:.0f},{p[1]:.0f},{p[2]:.1f}"
            if cur != last: log(cur); last = cur
        except Exception as e: log("K err", e)
        time.sleep(2)
threading.Thread(target=klipper, daemon=True).start()
# The printer stops pushing to a client that never talks; reconnect every 120 s instead of sending anything.
seen = {}; s = connect(H, 9999); since = time.time()
while time.time() < END:
    if time.time() - since > 120:
        try: s.close()
        except Exception: pass
        s = connect(H, 9999); since = time.time()
    try: m = read_json(s)
    except socket.timeout: continue
    except Exception as e:
        log("C reconnect", e); time.sleep(1); s = connect(H, 9999); since = time.time(); continue
    if not isinstance(m, dict): continue
    ch = {}
    for key, v in m.items():
        if key in NOISY or key in ("historyList", "elapseVideoList", "retGcodeFileInfo", "objects"): continue
        if seen.get(key) != v: ch[key] = v if len(str(v)) < 120 else str(v)[:120] + "…"; seen[key] = v
    if ch: log("C", ch)
