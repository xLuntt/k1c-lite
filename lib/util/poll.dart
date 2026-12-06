/// Checks [done] every [every] until it is true or [limit] has passed; returns the last answer.
Future<bool> pollUntil(
  bool Function() done,
  Duration limit, {
  Duration every = const Duration(milliseconds: 200),
}) async {
  final end = DateTime.now().add(limit);
  while (!done()) {
    if (!DateTime.now().isBefore(end)) return false;
    await Future<void>.delayed(every);
  }
  return true;
}
