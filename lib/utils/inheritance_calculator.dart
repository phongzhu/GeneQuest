import '../models/family_profile.dart';

CrossOutcome calculateBasicCross(String father, String mother) {
  return _calculate(
    father.split(''),
    mother.split(''),
    _simpleGenotype,
    (a, b) => a == 'B' || b == 'B'
        ? 'Modeled dominant trait'
        : 'Modeled recessive trait',
  );
}

CrossOutcome calculateAboCross(List<String> father, List<String> mother) {
  return _calculate(father, mother, _aboGenotype, (a, b) {
    final alleles = {a, b};
    if (alleles.contains('Iᴬ') && alleles.contains('Iᴮ')) return 'Type AB';
    if (alleles.contains('Iᴬ')) return 'Type A';
    if (alleles.contains('Iᴮ')) return 'Type B';
    return 'Type O';
  });
}

CrossOutcome calculateConditionCross(String father, String mother) {
  return _calculate(father.split(''), mother.split(''), _simpleGenotype, (
    a,
    b,
  ) {
    final recessiveCount = [a, b].where((allele) => allele == 'n').length;
    if (recessiveCount == 2) return 'Affected in this model';
    if (recessiveCount == 1) return 'Carrier';
    return 'Unaffected, not a carrier';
  });
}

CrossOutcome _calculate(
  List<String> father,
  List<String> mother,
  String Function(String, String) genotype,
  String Function(String, String) phenotype,
) {
  final cells = <String>[];
  final genotypes = <String, int>{};
  final phenotypes = <String, int>{};
  for (final maternalAllele in mother) {
    for (final paternalAllele in father) {
      final cell = genotype(paternalAllele, maternalAllele);
      final outcome = phenotype(paternalAllele, maternalAllele);
      cells.add(cell);
      genotypes[cell] = (genotypes[cell] ?? 0) + 25;
      phenotypes[outcome] = (phenotypes[outcome] ?? 0) + 25;
    }
  }
  return CrossOutcome(
    parent1Alleles: father,
    parent2Alleles: mother,
    cells: cells,
    genotypes: genotypes,
    phenotypes: phenotypes,
  );
}

String _simpleGenotype(String a, String b) {
  final pair = [a, b]
    ..sort((x, y) {
      final xUpper = x == x.toUpperCase();
      final yUpper = y == y.toUpperCase();
      if (xUpper != yUpper) return xUpper ? -1 : 1;
      return x.compareTo(y);
    });
  return pair.join();
}

String _aboGenotype(String a, String b) {
  const rank = {'Iᴬ': 0, 'Iᴮ': 1, 'i': 2};
  final pair = [a, b]..sort((x, y) => (rank[x] ?? 9).compareTo(rank[y] ?? 9));
  return pair.join();
}
