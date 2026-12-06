"""Minimal websocket client shared by the tools (stdlib only): handshake, masked text send, frame reader.
A peer that closes raises ConnectionError instead of spinning on empty reads."""
import base64, json, os, socket, struct


def connect(host, port, path="/", timeout=2.0):
    s = socket.create_connection((host, port), 5)
    key = base64.b64encode(os.urandom(16)).decode()
    s.send(f"GET {path} HTTP/1.1\r\nHost: {host}:{port}\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n"
           f"Sec-WebSocket-Key: {key}\r\nSec-WebSocket-Version: 13\r\n\r\n".encode())
    head = b""
    while b"\r\n\r\n" not in head:
        chunk = s.recv(1)
        if not chunk:
            raise ConnectionError("closed during handshake")
        head += chunk
    s.settimeout(timeout)
    return s


def _exact(s, n):
    out = b""
    while len(out) < n:
        chunk = s.recv(n - len(out))
        if not chunk:
            raise ConnectionError("closed")
        out += chunk
    return out


def send_json(s, obj):
    data = json.dumps(obj).encode(); mask = os.urandom(4)
    n = len(data)
    hdr = bytes([0x81]) + (bytes([0x80 | n]) if n < 126 else bytes([0x80 | 126]) + struct.pack(">H", n))
    s.send(hdr + mask + bytes(c ^ mask[i % 4] for i, c in enumerate(data)))


def read_json(s):
    """Next text frame decoded as JSON (None for other frames / non-JSON). Raises socket.timeout or ConnectionError."""
    hdr = _exact(s, 2)
    n = hdr[1] & 127
    if n == 126: n = struct.unpack(">H", _exact(s, 2))[0]
    elif n == 127: n = struct.unpack(">Q", _exact(s, 8))[0]
    data = _exact(s, n)
    if hdr[0] & 0x0F != 1:
        return None
    try:
        return json.loads(data)
    except ValueError:
        return None
