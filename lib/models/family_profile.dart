class ParentProfile {
  const ParentProfile({
    required this.name,
    required this.role,
    required this.basicTrait,
    required this.basicGenotype,
    required this.bloodType,
    required this.aboAlleles,
    required this.conditionStatus,
    required this.conditionGenotype,
    required this.medicalHistory,
  });

  final String name;
  final String role;
  final String basicTrait;
  final String basicGenotype;
  final String bloodType;
  final List<String> aboAlleles;
  final String conditionStatus;
  final String conditionGenotype;
  final String medicalHistory;

  String get aboGenotype => aboAlleles.join();
}

class FamilyProfile {
  const FamilyProfile({
    required this.name,
    required this.description,
    required this.imageAsset,
    required this.father,
    required this.mother,
  });

  final String name;
  final String description;
  final String imageAsset;
  final ParentProfile father;
  final ParentProfile mother;
}

class CrossOutcome {
  const CrossOutcome({
    required this.parent1Alleles,
    required this.parent2Alleles,
    required this.cells,
    required this.genotypes,
    required this.phenotypes,
  });

  final List<String> parent1Alleles;
  final List<String> parent2Alleles;
  final List<String> cells;
  final Map<String, int> genotypes;
  final Map<String, int> phenotypes;
}
