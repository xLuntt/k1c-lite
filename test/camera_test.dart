import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/camera/active_stream.dart';
import 'package:k1c_lite/camera/creality_signalling.dart';

void main() {
  group('Creality local WebRTC signalling (ADR 0003)', () {
    test('endpoint on port 8000', () {
      expect(CrealitySignalling.uri('192.168.1.50').toString(), 'http://192.168.1.50:8000/call/webrtc_local');
    });

    test('offer is base64(JSON)', () {
      final body = CrealitySignalling.encodeOffer('v=0\r\n');
      expect(jsonDecode(utf8.decode(base64Decode(body))), {'type': 'offer', 'sdp': 'v=0\r\n'});
    });

    test('answer: base64(JSON), plain JSON, or HTML/empty → null', () {
      final answer = {'type': 'answer', 'sdp': 'v=0'};
      expect(CrealitySignalling.decodeAnswer(base64Encode(utf8.encode(jsonEncode(answer)))), answer);
      expect(CrealitySignalling.decodeAnswer(jsonEncode(answer)), answer);
      expect(CrealitySignalling.decodeAnswer('<!DOCTYPE html>'), isNull);
      expect(CrealitySignalling.decodeAnswer('{}'), isNull); // printer's reply to a GET / bad offer
      expect(CrealitySignalling.decodeAnswer(''), isNull);
    });
  });

  group('camera autoplay (ticket v2/10)', () {
    bool start({bool covered = false, bool fg = true, bool manual = false, bool active = false}) =>
        CameraAutoplay.shouldStart(coveredByPage: covered, foreground: fg, manuallyStopped: manual, isActive: active);

    test('starts by itself on a visible screen', () => expect(start(), isTrue));
    test('not under another page, not in background, not after ⏹, not twice', () {
      expect(start(covered: true), isFalse);
      expect(start(fg: false), isFalse);
      expect(start(manual: true), isFalse);
      expect(start(active: true), isFalse);
    });
    test('stops when a page covers it or the app is hidden', () {
      expect(CameraAutoplay.shouldStop(coveredByPage: true, foreground: true, isActive: true), isTrue);
      expect(CameraAutoplay.shouldStop(coveredByPage: false, foreground: false, isActive: true), isTrue);
      expect(CameraAutoplay.shouldStop(coveredByPage: false, foreground: true, isActive: true), isFalse);
    });
  });
}
