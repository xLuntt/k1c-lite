import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/print/print_start.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:k1c_lite/printers/printer_config.dart';
import 'package:k1c_lite/printers/printer_providers.dart';
import 'package:k1c_lite/printers/printer_session.dart';

/// Ticket v2/20 on the S24: "Imprimir" from Detalhes do arquivo said "a impressora não confirmou o início" while
/// :9999 reported state 9 one second after the tap. The status provider was only watched by pages covered by
/// Detalhes, and Riverpod 3 pauses subscriptions of widgets that are not visible (TickerMode), so a plain ref.read
/// kept the value from before the tap. FileActions now waits through ProviderContainer subscriptions, which are
/// neither paused nor closed when the page goes away.
const config = PrinterConfig(id: 'k1c', name: 'K1C', host: 'k1c.invalid'); // providers overridden: never contacted

class _Covered extends ConsumerWidget {
  const _Covered();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(crealityStatusProvider(config)); // like the Dispositivos card / Bancada LED button
    return const Scaffold(body: Text('covered'));
  }
}

/// Mirrors FileActions._startViaCreality's wait: container subscriptions, closed when the wait ends.
class _Detail extends StatelessWidget {
  const _Detail({required this.onResult});

  final void Function(bool) onResult;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: TextButton(
      onPressed: () async {
        final container = ProviderScope.containerOf(context, listen: false);
        final snapshot = container.listen(printerSnapshotProvider(config), (_, _) {});
        final creality = container.listen(crealityStatusProvider(config), (_, _) {});
        try {
          onResult(
            await PrintStart.waitConfirmed(
              file: 'a.gcode',
              read: () => (snapshot.read().value?.printer, creality.read().value),
              crealityStateBefore: creality.read().value?.printState,
              limit: const Duration(seconds: 3),
            ),
          );
        } finally {
          snapshot.close();
          creality.close();
        }
      },
      child: const Text('imprimir'),
    ),
  );
}

void main() {
  late StreamController<CrealityStatus> status;
  late List<bool> results;

  Future<void> open(WidgetTester tester) async {
    status = StreamController<CrealityStatus>.broadcast();
    results = [];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          crealityStatusProvider.overrideWith((ref, config) => status.stream),
          printerSnapshotProvider.overrideWith((ref, config) => Stream.value(const PrinterSnapshot(PrinterLink.ready))),
        ],
        child: const MaterialApp(home: _Covered()),
      ),
    );
    status.add(const CrealityStatus().merge('{"state": 0}'));
    await tester.pump();
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute<void>(builder: (_) => _Detail(onResult: results.add)));
    await tester.pumpAndSettle();
  }

  Future<void> pumpFor(WidgetTester tester, int ticks) async {
    for (var i = 0; i < ticks; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  testWidgets('a start reported by :9999 (state 9) is seen although only covered pages watch the status', (
    tester,
  ) async {
    await open(tester);
    await tester.tap(find.text('imprimir'));
    await tester.pump(const Duration(milliseconds: 300));
    status.add(const CrealityStatus().merge('{"state": 9, "enableSelfTest": 1}')); // printer: start sequence
    await pumpFor(tester, 20);
    expect(results, [true]);
    unawaited(status.close()); // the covered page's listener is paused: close() would wait forever
  });

  testWidgets('leaving Detalhes during the wait neither throws nor loses the confirmation', (tester) async {
    await open(tester);
    await tester.tap(find.text('imprimir'));
    await tester.pump(const Duration(milliseconds: 300));
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    status.add(const CrealityStatus().merge('{"state": 9}'));
    await pumpFor(tester, 20);
    expect(results, [true]);
    expect(tester.takeException(), isNull);
    unawaited(status.close());
  });
}
