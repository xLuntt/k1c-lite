import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/console.dart';

/// Ticket v2/28: the Terminal's "Comandos" tab (search + favourites).
void main() {
  const hints = [
    CommandHint('G28', 'Home dos eixos'),
    CommandHint('SET_FAN_SPEED', 'Sets the speed of a fan'),
    CommandHint('FIRMWARE_RESTART', 'Restart firmware, host, and reload config'),
    CommandHint('M104', 'Temperatura do bico (S)'),
  ];

  List<String> names(List<CommandHint> l) => l.map((h) => h.name).toList();

  group('CommandCatalog.sections', () {
    test('no favourites: everything sorted under Todos', () {
      final s = CommandCatalog.sections(hints, favorites: const [], query: '');
      expect(s.favorites, isEmpty);
      expect(names(s.others), ['FIRMWARE_RESTART', 'G28', 'M104', 'SET_FAN_SPEED']);
    });

    test('favourites first, in the order starred, not repeated below', () {
      final s = CommandCatalog.sections(hints, favorites: const ['M104', 'G28'], query: '');
      expect(names(s.favorites), ['M104', 'G28']);
      expect(names(s.others), ['FIRMWARE_RESTART', 'SET_FAN_SPEED']);
      expect(s.favorites.first.description, 'Temperatura do bico (S)');
    });

    test('a favourite the printer no longer reports stays, without description', () {
      final s = CommandCatalog.sections(hints, favorites: const ['OLD_MACRO'], query: '');
      expect(names(s.favorites), ['OLD_MACRO']);
      expect(s.favorites.single.description, isNull);
    });

    test('search is case-insensitive over name and description, in both sections', () {
      final s = CommandCatalog.sections(hints, favorites: const ['G28'], query: 'fan');
      expect(s.favorites, isEmpty);
      expect(names(s.others), ['SET_FAN_SPEED']);
      final t = CommandCatalog.sections(hints, favorites: const ['G28'], query: 'EIXOS');
      expect(names(t.favorites), ['G28']);
      expect(t.others, isEmpty);
      final r = CommandCatalog.sections(hints, favorites: const [], query: '  restart ');
      expect(names(r.others), ['FIRMWARE_RESTART']);
    });
  });

  group('command names compare without case (v2/29)', () {
    test('a favourite saved in another case still matches the printer command', () {
      final s = CommandCatalog.sections(hints, favorites: const ['g28'], query: '');
      expect(names(s.favorites), ['G28']);
      expect(s.favorites.single.description, 'Home dos eixos');
      expect(names(s.others), isNot(contains('G28')));
    });

    test('toggling in another case removes the favourite', () {
      expect(CommandCatalog.toggleFavorite(['G28'], 'g28'), isEmpty);
    });
  });

  group('CommandCatalog.toggleFavorite', () {
    test('adds at the end, removes when present', () {
      var f = <String>[];
      f = CommandCatalog.toggleFavorite(f, 'G28');
      f = CommandCatalog.toggleFavorite(f, 'M104');
      expect(f, ['G28', 'M104']);
      f = CommandCatalog.toggleFavorite(f, 'G28');
      expect(f, ['M104']);
    });
  });
}
