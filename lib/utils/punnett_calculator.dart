import '../models/models.dart';

PunnettResult calculatePunnett(
  String parent1,
  String parent2, {
  String dominantLabel = 'Dominant trait',
  String recessiveLabel = 'Recessive trait',
}) {
  final a = parent1.split(''), b = parent2.split('');
  final cells = <String>[];
  for (final x in a) {
    for (final y in b) {
      final pair = [x, y]
        ..sort(
          (m, n) => m.toLowerCase() == n.toLowerCase()
              ? (m == m.toUpperCase() ? -1 : 1)
              : m.compareTo(n),
        );
      cells.add(pair.join());
    }
  }
  final counts = <String, int>{};
  for (final cell in cells) {
    counts[cell] = (counts[cell] ?? 0) + 25;
  }
  final recessive = cells.where((e) => e == e.toLowerCase()).length * 25;
  return PunnettResult(cells, counts, {
    dominantLabel: 100 - recessive,
    recessiveLabel: recessive,
  });
}
