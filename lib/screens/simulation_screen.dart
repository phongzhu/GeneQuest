import 'dart:io';

import 'package:flutter/material.dart';
import '../components/common.dart';
import '../data/family_data.dart';
import '../models/family_profile.dart';
import '../theme/app_theme.dart';
import '../utils/inheritance_calculator.dart';

class SimulationScreen extends StatefulWidget {
  const SimulationScreen({super.key});

  @override
  State<SimulationScreen> createState() => _SimulationScreenState();
}

class _SimulationScreenState extends State<SimulationScreen> {
  int selectedFamily = 0;
  bool showFamily = false;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Family Genetics Simulator',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          const Text(
            'Choose a fictional family, review both parents, then compare three inheritance models.',
            style: TextStyle(color: AppColors.secondary, height: 1.35),
          ),
          const SizedBox(height: 12),
          const EducationalDisclaimer(
            text:
                'All people and histories below are fictional. Medical history is shown for context only and is never used to diagnose or calculate personal health risk.',
          ),
          const SizedBox(height: 12),
          const Text(
            'Choose a family',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<int>(
            initialValue: selectedFamily,
            decoration: const InputDecoration(
              labelText: 'Family',
              prefixIcon: Icon(Icons.family_restroom),
            ),
            items: List.generate(
              fictionalFamilies.length,
              (index) => DropdownMenuItem(
                value: index,
                child: Text(fictionalFamilies[index].name),
              ),
            ),
            onChanged: (index) {
              if (index == null) return;
              setState(() {
                selectedFamily = index;
                showFamily = false;
              });
            },
          ),
          const SizedBox(height: 10),
          _FamilyCatalogCard(
            family: fictionalFamilies[selectedFamily],
            expanded: showFamily,
            onTap: () => setState(() => showFamily = !showFamily),
          ),
          if (showFamily) ...[
            const SizedBox(height: 6),
            PrimaryButton(
              label: 'Simulate ${fictionalFamilies[selectedFamily].name}',
              icon: Icons.science_outlined,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FamilySimulationResultScreen(
                    family: fictionalFamilies[selectedFamily],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

Widget _familyImage(FamilyProfile family) {
  final isAsset = family.imageAsset.startsWith('assets/');
  return isAsset
      ? Image.asset(
          family.imageAsset,
          width: double.infinity,
          fit: BoxFit.cover,
        )
      : Image.file(
          File(family.imageAsset),
          width: double.infinity,
          fit: BoxFit.cover,
        );
}

class _FamilyCatalogCard extends StatelessWidget {
  const _FamilyCatalogCard({
    required this.family,
    required this.expanded,
    required this.onTap,
  });

  final FamilyProfile family;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    elevation: expanded ? 3 : 1,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
      side: BorderSide(
        color: expanded ? AppColors.primary : AppColors.border,
        width: expanded ? 1.5 : 1,
      ),
    ),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: expanded
                      ? AppColors.primary
                      : AppColors.sage,
                  foregroundColor: expanded ? Colors.white : AppColors.primary,
                  child: const Icon(Icons.family_restroom, size: 19),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        family.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        family.description,
                        style: const TextStyle(
                          color: AppColors.secondary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedRotation(
                  turns: expanded ? .5 : 0,
                  duration: const Duration(milliseconds: 220),
                  child: const Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 260),
              crossFadeState: expanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: const Padding(
                padding: EdgeInsets.only(top: 5),
                child: Text(
                  'Tap to view father, mother, traits, and family illustration',
                  style: TextStyle(color: AppColors.secondary, fontSize: 11),
                ),
              ),
              secondChild: Column(
                children: [
                  const SizedBox(height: 11),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: AspectRatio(
                      aspectRatio: 3 / 2,
                      child: _familyImage(family),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Fictional family illustration · child shown is one imagined possibility',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.secondary, fontSize: 9.5),
                  ),
                  const SizedBox(height: 10),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: _ParentCatalog(parent: family.father)),
                        SizedBox(width: 8),
                        Expanded(child: _ParentCatalog(parent: family.mother)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ParentCatalog extends StatelessWidget {
  const _ParentCatalog({required this.parent});
  final ParentProfile parent;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(9),
    decoration: BoxDecoration(
      color: AppColors.cream.withValues(alpha: .55),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(parent.role.toUpperCase(), style: _labelStyle),
        Text(
          parent.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
        ),
        const SizedBox(height: 8),
        _CatalogFact(
          icon: Icons.auto_awesome_outlined,
          label: 'Basic trait',
          value: '${parent.basicTrait} (${parent.basicGenotype})',
        ),
        _CatalogFact(
          icon: Icons.water_drop_outlined,
          label: 'ABO blood',
          value: '${parent.bloodType} (${parent.aboGenotype})',
        ),
        _CatalogFact(
          icon: Icons.health_and_safety_outlined,
          label: 'Condition model',
          value: '${parent.conditionStatus} (${parent.conditionGenotype})',
        ),
        _CatalogFact(
          icon: Icons.history_outlined,
          label: 'Medical history',
          value: parent.medicalHistory,
        ),
      ],
    ),
  );
}

class _CatalogFact extends StatelessWidget {
  const _CatalogFact({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 13, color: AppColors.primary),
        const SizedBox(width: 5),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label.toUpperCase(),
                style: _labelStyle.copyWith(fontSize: 8),
              ),
              Text(value, style: const TextStyle(fontSize: 10.5, height: 1.25)),
            ],
          ),
        ),
      ],
    ),
  );
}

const _labelStyle = TextStyle(
  color: AppColors.success,
  fontWeight: FontWeight.w800,
  fontSize: 9,
  letterSpacing: .4,
);

class FamilySimulationResultScreen extends StatelessWidget {
  const FamilySimulationResultScreen({super.key, required this.family});
  final FamilyProfile family;

  @override
  Widget build(BuildContext context) {
    final basic = calculateBasicCross(
      family.father.basicGenotype,
      family.mother.basicGenotype,
    );
    final abo = calculateAboCross(
      family.father.aboAlleles,
      family.mother.aboAlleles,
    );
    final condition = calculateConditionCross(
      family.father.conditionGenotype,
      family.mother.conditionGenotype,
    );
    return Scaffold(
      appBar: const ScreenHeader(title: 'Family Results'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                family.name,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Text(
                'Possible outcomes from three independent classroom models',
                style: TextStyle(color: AppColors.secondary),
              ),
              const SizedBox(height: 10),
              const EducationalDisclaimer(
                text:
                    'Each square is one equally likely allele combination in a simplified model. Outcomes are possibilities, not predictions for a real child or family.',
              ),
              const SizedBox(height: 8),
              SoftCard(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'One possible child illustration',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 7),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AspectRatio(
                        aspectRatio: 3 / 2,
                        child: _familyImage(family),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This artwork is an imaginative example—not a face prediction. A child’s appearance depends on many genes, development, and environment, which a 2 × 2 Punnett square cannot reconstruct.',
                      style: TextStyle(
                        color: AppColors.secondary,
                        fontSize: 11,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _CrossSection(
                icon: Icons.auto_awesome_outlined,
                title: 'Basic trait',
                subtitle:
                    'Single-gene dominance model: B is dominant and b is recessive.',
                father: family.father,
                mother: family.mother,
                fatherValue: family.father.basicGenotype,
                motherValue: family.mother.basicGenotype,
                result: basic,
                animationDelay: Duration.zero,
              ),
              _CrossSection(
                icon: Icons.water_drop_outlined,
                title: 'ABO blood type',
                subtitle:
                    'Iᴬ and Iᴮ are codominant; i is recessive. Rh factor is not modeled.',
                father: family.father,
                mother: family.mother,
                fatherValue:
                    '${family.father.bloodType} · ${family.father.aboGenotype}',
                motherValue:
                    '${family.mother.bloodType} · ${family.mother.aboGenotype}',
                result: abo,
                animationDelay: const Duration(milliseconds: 1500),
              ),
              _CrossSection(
                icon: Icons.health_and_safety_outlined,
                title: 'Inherited condition',
                subtitle:
                    'Fictional autosomal-recessive model: N is typical and n is the modeled variant.',
                father: family.father,
                mother: family.mother,
                fatherValue:
                    '${family.father.conditionStatus} · ${family.father.conditionGenotype}',
                motherValue:
                    '${family.mother.conditionStatus} · ${family.mother.conditionGenotype}',
                result: condition,
                animationDelay: const Duration(milliseconds: 3000),
              ),
              const SizedBox(height: 4),
              SoftCard(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.medical_information_outlined,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Medical history context',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${family.father.name}: ${family.father.medicalHistory}',
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${family.mother.name}: ${family.mother.medicalHistory}',
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'These histories are fictional and are not inputs to any Punnett square above. Many real conditions are influenced by multiple genes, environment, and other factors.',
                      style: TextStyle(
                        color: AppColors.secondary,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: 'Try Another Family',
                icon: Icons.refresh,
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 8),
              SecondaryButton(
                label: 'Back to Dashboard',
                onPressed: () =>
                    Navigator.popUntil(context, (route) => route.isFirst),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CrossSection extends StatelessWidget {
  const _CrossSection({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.father,
    required this.mother,
    required this.fatherValue,
    required this.motherValue,
    required this.result,
    required this.animationDelay,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final ParentProfile father;
  final ParentProfile mother;
  final String fatherValue;
  final String motherValue;
  final CrossOutcome result;
  final Duration animationDelay;

  String get _calculationDetail {
    if (title == 'ABO blood type') {
      return 'Each parent contributes one ABO allele. Iᴬ and Iᴮ are both expressed together, while i is expressed only when paired with another i. The percentages apply only because the displayed parental genotypes are known; blood type alone may allow more than one genotype.';
    }
    if (title == 'Inherited condition') {
      return 'This assumes one fictional autosomal-recessive gene with complete penetrance. NN is unaffected and not a carrier, Nn is an unaffected carrier, and nn is affected in this model. Every pregnancy is an independent event; family medical history is not included in this calculation.';
    }
    return 'Each parent contributes one allele. Any genotype containing B displays the modeled dominant outcome; only bb displays the modeled recessive outcome. This is a deliberately simplified classroom trait and must not be used to predict a child’s real appearance.';
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: SoftCard(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.sage,
                foregroundColor: AppColors.primary,
                child: Icon(icon, size: 19),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.secondary,
                        fontSize: 11,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _ParentCrossLabel(
                    label: 'Father',
                    name: father.name,
                    value: fatherValue,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Center(
                    child: Text(
                      '×',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: _ParentCrossLabel(
                    label: 'Mother',
                    name: mother.name,
                    value: motherValue,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          const Text(
            'Punnett square',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 7),
          _AllelePunnettSquare(result: result, delay: animationDelay),
          const SizedBox(height: 6),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.motion_photos_on_outlined,
                size: 14,
                color: AppColors.success,
              ),
              SizedBox(width: 5),
              Text(
                'Alleles enter each box in inheritance order',
                style: TextStyle(color: AppColors.secondary, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 13),
          const Text(
            'Possible outcomes',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 5),
          ...result.phenotypes.entries.map(
            (entry) => _ProbabilityBar(label: entry.key, value: entry.value),
          ),
          const SizedBox(height: 9),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: result.genotypes.entries
                .map(
                  (entry) => Chip(
                    visualDensity: VisualDensity.compact,
                    backgroundColor: AppColors.cream,
                    side: const BorderSide(color: AppColors.border),
                    label: Text(
                      '${entry.key}  ${entry.value}%',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.sage.withValues(alpha: .42),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'How this result was calculated',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  '1. Separate each parent’s two alleles.\n'
                  '2. Pair every paternal allele with every maternal allele.\n'
                  '3. Each of the four equally likely boxes contributes 25%.\n'
                  '4. Combine matching genotypes into the totals above.',
                  style: const TextStyle(fontSize: 11, height: 1.45),
                ),
                const SizedBox(height: 7),
                Text(
                  _calculationDetail,
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _ParentCrossLabel extends StatelessWidget {
  const _ParentCrossLabel({
    required this.label,
    required this.name,
    required this.value,
  });
  final String label;
  final String name;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: AppColors.cream.withValues(alpha: .55),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: _labelStyle),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 11),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
        ),
      ],
    ),
  );
}

class _AllelePunnettSquare extends StatefulWidget {
  const _AllelePunnettSquare({required this.result, required this.delay});
  final CrossOutcome result;
  final Duration delay;

  @override
  State<_AllelePunnettSquare> createState() => _AllelePunnettSquareState();
}

class _AllelePunnettSquareState extends State<_AllelePunnettSquare>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    Future<void>.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _cell(String text, {bool header = false}) => Container(
    height: 43,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: header ? AppColors.sage : Colors.white,
      border: Border.all(color: AppColors.border),
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 14,
        fontWeight: header ? FontWeight.w700 : FontWeight.w900,
      ),
    ),
  );

  Widget _animatedCell(int index) => AnimatedBuilder(
    animation: _controller,
    builder: (context, _) {
      final start = index * .16;
      final progress = ((_controller.value - start) / .48).clamp(0.0, 1.0);
      final paternal = widget.result.parent1Alleles[index % 2];
      final maternal = widget.result.parent2Alleles[index ~/ 2];
      final first = (progress / .42).clamp(0.0, 1.0);
      final second = ((progress - .32) / .4).clamp(0.0, 1.0);
      final combined = ((progress - .78) / .22).clamp(0.0, 1.0);
      return Container(
        height: 43,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Color.lerp(Colors.white, AppColors.cream, combined * .7),
          border: Border.all(
            color: combined > 0 ? AppColors.lightBrown : AppColors.border,
            width: combined > 0 ? 1.4 : 1,
          ),
        ),
        child: combined > 0
            ? Opacity(
                opacity: combined,
                child: Transform.scale(
                  scale: .82 + (.18 * combined),
                  child: Text(
                    widget.result.cells[index],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Opacity(
                    opacity: first,
                    child: Transform.translate(
                      offset: Offset(0, -10 * (1 - first)),
                      child: Text(
                        paternal,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  Opacity(
                    opacity: second,
                    child: Transform.translate(
                      offset: Offset(-10 * (1 - second), 0),
                      child: Text(
                        maternal,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                ],
              ),
      );
    },
  );

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        children: [
          const Expanded(child: SizedBox()),
          Expanded(child: _cell(widget.result.parent1Alleles[0], header: true)),
          Expanded(child: _cell(widget.result.parent1Alleles[1], header: true)),
        ],
      ),
      Row(
        children: [
          Expanded(child: _cell(widget.result.parent2Alleles[0], header: true)),
          Expanded(child: _animatedCell(0)),
          Expanded(child: _animatedCell(1)),
        ],
      ),
      Row(
        children: [
          Expanded(child: _cell(widget.result.parent2Alleles[1], header: true)),
          Expanded(child: _animatedCell(2)),
          Expanded(child: _animatedCell(3)),
        ],
      ),
    ],
  );
}

class _ProbabilityBar extends StatelessWidget {
  const _ProbabilityBar({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 7),
    child: Row(
      children: [
        Expanded(
          flex: 4,
          child: Text(label, style: const TextStyle(fontSize: 12)),
        ),
        Expanded(
          flex: 3,
          child: LinearProgressIndicator(
            value: value / 100,
            minHeight: 7,
            borderRadius: BorderRadius.circular(5),
            backgroundColor: AppColors.cream,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 35,
          child: Text(
            '$value%',
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
          ),
        ),
      ],
    ),
  );
}
