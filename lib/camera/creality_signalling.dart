// Creality WebRTC signalling adapted from `_connectCreality()` in Mobileraker Pro
// (https://github.com/Clon1998/mobileraker_pro_pub), Copyright (c) Patrick Schmidt, Mobileraker License v1:
// noncommercial use only. Licence text: assets/licenses/MOBILERAKER-PRO-LICENSE.md; see THIRD_PARTY_NOTICES.md.

import 'dart:convert';

/// Creality's local WebRTC signalling (stock K1C firmware, port 8000). Mirrors the printer's own
/// page at http://ip:8000/: POST base64(JSON offer) → base64(JSON answer). See ADR 0003.
abstract final class CrealitySignalling {
  static Uri uri(String host) => Uri(scheme: 'http', host: host, port: 8000, path: '/call/webrtc_local');

  static const stunServer = 'stun:stun.l.google.com:19302';

  static String encodeOffer(String sdp) => base64Encode(utf8.encode(jsonEncode({'type': 'offer', 'sdp': sdp})));

  /// Returns the answer map, or null for HTML pages, empty bodies and answers without SDP.
  static Map<String, dynamic>? decodeAnswer(String raw) {
    raw = raw.trim();
    if (raw.isEmpty || raw.startsWith('<')) return null;
    Map<String, dynamic>? parse(String s) {
      try {
        final v = jsonDecode(s);
        return v is Map<String, dynamic> && v['sdp'] is String ? v : null;
      } catch (_) {
        return null;
      }
    }

    String? fromBase64;
    try {
      fromBase64 = utf8.decode(base64Decode(raw));
    } catch (_) {}
    return (fromBase64 == null ? null : parse(fromBase64)) ?? parse(raw);
  }
}
