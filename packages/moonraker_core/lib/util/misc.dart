
/*
 * Copyright (c) 2023-2026. Patrick Schmidt.
 * All rights reserved.
 */

import 'dart:io';

import 'package:moonraker_core/util/extensions/dio_options_extension.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:stringr/stringr.dart';

import '../exceptions/mobileraker_exception.dart';
import '../network/json_rpc_client.dart';
import '../util/extensions/object_extension.dart';
import '../util/extensions/uri_extension.dart';

Uri? buildMoonrakerWebSocketUri(String? enteredURL, [bool defaultPathIfEmpty = true]) {
  var normalizedURL = _normalizeURL(enteredURL);
  if (normalizedURL == null) return null;

  var scheme = normalizedURL.scheme == 'wss' || normalizedURL.scheme == 'https' ? 'wss' : 'ws';
  var path = defaultPathIfEmpty && normalizedURL.hasEmptyPath ? 'websocket' : normalizedURL.path;

  return normalizedURL.replace(path: path, scheme: scheme);
}

Uri? buildMoonrakerHttpUri(String? enteredURL) {
  var normalizedURL = _normalizeURL(enteredURL);
  if (normalizedURL == null) return null;

  var scheme = normalizedURL.scheme == 'wss' || normalizedURL.scheme == 'https' ? 'https' : 'http';

  return normalizedURL.replace(scheme: scheme);
}

///Returns a URI that is either based from the machineURI or the camURI if it is absolute.
Uri buildWebCamUri(Uri machineUri, Uri camUri) {
  if (camUri.isAbsolute) return camUri;

  return machineUri
      .toHttpUri()
      // For K1 its a bad user experience to remove the printer port.
      // But if the printer port equals a default moonraker instance replace it with default http(s) port.
      .let((it) => it.hasPort && it.port == 7125 ? it.replace(port: it.isScheme('https') ? 443 : 80) : it)
      .resolveUri(camUri);
  // return machineUri.toHttpUri().removePort().resolveUri(camUri);
}

/// Builds the URI used to reach a webcam through a remote connection.
///
/// [allowCamPort] controls whether an explicit port on an absolute [camUri] is carried
/// over onto [remoteUri]. This is correct for a self-hosted reverse proxy/port-forward
/// (a manual remote connection), where the remote host can expose arbitrary ports, but
/// wrong for a managed tunnel like OctoEverywhere, which only ever listens on its own
/// port (typically 443) - carrying over the camera's local port there produces an
/// address nothing is listening on.
Uri buildRemoteWebCamUri(Uri remoteUri, Uri machineUri, Uri camUri, {bool allowCamPort = true}) {
  if (camUri.isAbsolute) {
    if (_isSameHost(camUri.host, machineUri.host)) {
      return remoteUri.replace(
          path: camUri.path,
          query: camUri.query.isEmpty ? null : camUri.query,
          port: allowCamPort && camUri.hasPort ? camUri.port : remoteUri.port);
    } else {
      return camUri;
    }
  } else {
    return remoteUri.toHttpUri().resolveUri(camUri);
  }
}

/// Wraps a bare (unbracketed) IPv6 literal host of [url] in brackets, as required by RFC 3986.
/// E.g. `fe80::1` -> `[fe80::1]` and `http://2001:db8::1/path` -> `http://[2001:db8::1]/path`.
///
/// A bare IPv6 host can not carry a port, as `2001:db8::1:7125` is itself a valid address.
/// Users have to use the bracketed form `[2001:db8::1]:7125` in that case.
String bracketIPv6Host(String url) {
  final schemeMatch = RegExp(r'^[A-Za-z]+://').firstMatch(url);
  final prefix = schemeMatch?.group(0) ?? '';
  final rest = url.substring(prefix.length);

  final authorityEnd = rest.indexOf(RegExp(r'[/?#]'));
  final authority = authorityEnd == -1 ? rest : rest.substring(0, authorityEnd);
  final remainder = authorityEnd == -1 ? '' : rest.substring(authorityEnd);

  final userInfoEnd = authority.lastIndexOf('@');
  final userInfo = userInfoEnd == -1 ? '' : authority.substring(0, userInfoEnd + 1);
  final host = authority.substring(userInfoEnd + 1);

  if (host.startsWith('[') || InternetAddress.tryParse(host)?.type != InternetAddressType.IPv6) return url;

  return '$prefix$userInfo[$host]$remainder';
}

/// Compares hosts as addresses if both are IP literals, so equivalent IPv6 spellings
/// (`::1` vs `0:0:0:0:0:0:0:1`) match. Other hosts are compared case-insensitively.
bool _isSameHost(String a, String b) {
  final ipA = InternetAddress.tryParse(a.replaceAll('%25', '%'));
  final ipB = InternetAddress.tryParse(b.replaceAll('%25', '%'));
  if (ipA != null && ipB != null) return ipA == ipB;
  return a.toLowerCase() == b.toLowerCase();
}

Uri? _normalizeURL(String? enteredURL) {
  enteredURL = enteredURL?.let((it) => bracketIPv6Host(it.trim()));
  if (enteredURL == null || enteredURL.isEmpty) return null;
  // make sure a schema is available to ensure a host is properly parsed.
  // This is required because an IP is not parsed into the URI.host otherwise
  if (!enteredURL.startsWith(RegExp(r'[A-Za-z]+://'))) {
    enteredURL = 'http://$enteredURL';
  }
  if (enteredURL.endsWith('/')) {
    enteredURL = enteredURL.substring(0, enteredURL.length - 1);
  }

  return Uri.tryParse(enteredURL)?.replace(userInfo: '');
}

String beautifyName(String name) {
  return name.replaceAll('_', ' ').titleCase();
}

FormFieldValidator<T> notContains<T>(
  List<T> blockList, {
  String? errorText,
}) {
  return (T? valueCandidate) {
    if (valueCandidate != null) {
      assert(valueCandidate is! List && valueCandidate is! Map && valueCandidate is! Set);
      if (blockList.contains(valueCandidate)) {
        return errorText ?? 'Value in Blocklist!';
      }
    }
    return null;
  };
}

int hashAllNullable(Iterable<dynamic>? list) {
  if (list == null) return null.hashCode;
  return Object.hashAll(list);
}

