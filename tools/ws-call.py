"""Read-only: one Moonraker JSON-RPC call over the websocket (the app's transport).
Usage: K1C_HOST=<ip> tools/ws-call.py <method> [json params]"""
import json, os, socket, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from k1c_ws import connect, read_json, send_json

# Exact names only: a prefix like "server.history." would also allow delete_job / reset_totals.
READ_ONLY = {
    "server.info", "server.config", "server.files.list", "server.files.roots", "server.files.metadata",
    "server.files.get_directory", "server.history.list", "server.history.totals", "server.history.get_job",
    "server.gcode_store", "machine.system_info", "printer.info", "printer.objects.list", "printer.objects.query",
}
method = sys.argv[1]
if method not in READ_ONLY:
    sys.exit(f"refused: {method} is not a read-only method")
s = connect(os.environ["K1C_HOST"], 7125, "/websocket", timeout=10)
send_json(s, {"jsonrpc": "2.0", "method": method, "params": json.loads(sys.argv[2]) if len(sys.argv) > 2 else {}, "id": 7})
while True:
    m = read_json(s)
    if isinstance(m, dict) and m.get("id") == 7:
        print(json.dumps(m.get("error") or m.get("result"))[:2000])
        break
