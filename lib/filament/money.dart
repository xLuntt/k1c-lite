import 'package:flutter/services.dart';

/// Brazilian real values (ticket v2/12): "R$ 1.234,56".
abstract final class Money {
  static String format(double v) => 'R\$ ${field(v)}';

  /// Number part only, e.g. "1.234,56" — also the text put back in an input field.
  static String field(double v) {
    final cents = (v * 100).round();
    final neg = cents < 0;
    final abs = cents.abs();
    final digits = '${abs ~/ 100}';
    final grouped = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) grouped.write('.');
      grouped.write(digits[i]);
    }
    return '${neg ? '-' : ''}$grouped,${(abs % 100).toString().padLeft(2, '0')}';
  }

  /// Accepts "69", "69,90", "69.90", "1.234,56".
  static double? parse(String text) {
    final t = text.trim();
    if (t.isEmpty) return null;
    return double.tryParse(t.contains(',') ? t.replaceAll('.', '').replaceAll(',', '.') : t);
  }

  /// A typed price, where 0,00 (the empty bank-style field) means "no price".
  static double? priceOrNull(String text) {
    final v = parse(text);
    return (v == null || v <= 0) ? null : v;
  }
}

/// Bank-app style money field: starts at 0,00 and each digit enters from the right (5 → 0,05, 3 → 0,53…).
class CentsInputFormatter extends TextInputFormatter {
  const CentsInputFormatter({this.maxDigits = 9});

  final int maxDigits;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String only(String t) => t.replaceAll(RegExp(r'[^0-9]'), '');
    final old = only(oldValue.text).replaceFirst(RegExp(r'^0+'), '');
    final added = newValue.text.length - oldValue.text.length;
    final end = newValue.selection.end.clamp(0, newValue.text.length);
    var digits = added > 0
        ? old +
              only(newValue.text.substring((end - added).clamp(0, end), end)) // typed/pasted: append on the right
        : added < 0
        ? (old.isEmpty ? '' : old.substring(0, old.length - 1)) // backspace: drop the last digit
        : only(newValue.text);
    if (digits.length > maxDigits) digits = digits.substring(digits.length - maxDigits);
    final text = Money.field((int.tryParse(digits) ?? 0) / 100);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
