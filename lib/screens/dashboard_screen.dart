import 'package:flutter/material.dart';

import '../components/common.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.onNavigate});
  final ValueChanged<int> onNavigate;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String? selectedAnswer;
  bool submitted = false;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ContinueLearningCard(onContinue: () => widget.onNavigate(0)),
          const SizedBox(height: 24),
          const _SectionTitle('Your Progress'),
          const SizedBox(height: 10),
          const Row(
            children: [
              _ProgressTile(
                icon: Icons.menu_book_outlined,
                value: '6/9',
                label: 'Lessons',
              ),
              SizedBox(width: 9),
              _ProgressTile(
                icon: Icons.trending_up_rounded,
                value: '84%',
                label: 'Quiz Average',
              ),
              SizedBox(width: 9),
              _ProgressTile(
                icon: Icons.local_fire_department_outlined,
                value: '3 days',
                label: 'Study Streak',
              ),
            ],
          ),
          const SizedBox(height: 25),
          const _SectionTitle('Quick Simulation'),
          const SizedBox(height: 10),
          _QuickSimulationCard(onStart: () => widget.onNavigate(2)),
          const SizedBox(height: 12),
          _DailyQuestionCard(
            selected: selectedAnswer,
            submitted: submitted,
            onSelected: (answer) => setState(() {
              selectedAnswer = answer;
              submitted = false;
            }),
            onSubmit: selectedAnswer == null
                ? null
                : () => setState(() => submitted = true),
          ),
        ],
      ),
    ),
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      color: AppColors.dark,
      fontSize: 20,
      fontWeight: FontWeight.w900,
    ),
  );
}

class _ContinueLearningCard extends StatelessWidget {
  const _ContinueLearningCard({required this.onContinue});
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.dark,
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Color(0x263F2A20),
          blurRadius: 12,
          offset: Offset(0, 6),
        ),
      ],
    ),
    child: Stack(
      children: [
        Positioned(
          right: -4,
          top: 8,
          bottom: 8,
          child: Opacity(
            opacity: .22,
            child: Row(
              children: const [
                Icon(Icons.biotech_outlined, size: 72, color: AppColors.nude),
                Icon(Icons.grain, size: 48, color: AppColors.nude),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 14, 13),
          child: SizedBox(
            width: MediaQuery.sizeOf(context).width * .72,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.lightBrown.withValues(alpha: .32),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Text(
                    'LESSON 4',
                    style: TextStyle(
                      color: AppColors.cream,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: .6,
                    ),
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Dominant and Recessive Alleles',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Continue where you left off',
                  style: TextStyle(color: AppColors.nude, fontSize: 12),
                ),
                const SizedBox(height: 10),
                const Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: .6,
                        minHeight: 6,
                        backgroundColor: AppColors.primary,
                        color: AppColors.nude,
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      '60%',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: onContinue,
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_forward, size: 18),
                  label: const Text('Continue Lesson'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.background,
                    foregroundColor: AppColors.dark,
                    minimumSize: const Size(0, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    textStyle: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _ProgressTile extends StatelessWidget {
  const _ProgressTile({
    required this.icon,
    required this.value,
    required this.label,
  });
  final IconData icon;
  final String value, label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12714F3A),
            blurRadius: 7,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 19,
            backgroundColor: AppColors.sage,
            child: Icon(icon, color: AppColors.success, size: 22),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.dark,
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.secondary, fontSize: 11),
            ),
          ),
        ],
      ),
    ),
  );
}

class _QuickSimulationCard extends StatelessWidget {
  const _QuickSimulationCard({required this.onStart});
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) => SoftCard(
    color: Colors.white,
    padding: const EdgeInsets.all(12),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Try a Punnett Square',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 4),
              const Text(
                'Select parent genotypes and predict possible traits.',
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 7),
              FilledButton.icon(
                onPressed: onStart,
                iconAlignment: IconAlignment.end,
                icon: const Icon(Icons.arrow_forward, size: 17),
                label: const Text('Start Simulation'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(0, 34),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        const _MiniPunnettSquare(),
      ],
    ),
  );
}

class _MiniPunnettSquare extends StatelessWidget {
  const _MiniPunnettSquare();

  @override
  Widget build(BuildContext context) {
    const values = ['', 'P', 'p', 'P', 'PP', 'Pp', 'p', 'Pp', 'pp'];
    return SizedBox(
      width: 108,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemCount: values.length,
        itemBuilder: (context, index) => Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: index < 3 || index % 3 == 0
                ? AppColors.sage.withValues(alpha: .55)
                : Colors.white,
            border: Border.all(color: AppColors.border, width: .7),
          ),
          child: Text(
            values[index],
            style: TextStyle(
              color: index < 3 || index % 3 == 0
                  ? AppColors.success
                  : AppColors.dark,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class _DailyQuestionCard extends StatelessWidget {
  const _DailyQuestionCard({
    required this.selected,
    required this.submitted,
    required this.onSelected,
    required this.onSubmit,
  });
  final String? selected;
  final bool submitted;
  final ValueChanged<String> onSelected;
  final VoidCallback? onSubmit;

  @override
  Widget build(BuildContext context) => SoftCard(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.help_outline, color: AppColors.lightBrown, size: 19),
            SizedBox(width: 7),
            Text(
              'DAILY GENETICS QUESTION',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: .7,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        const Text(
          'Which genotype is heterozygous?',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 7),
        Row(
          children: ['PP', 'Pp', 'pp']
              .map(
                (answer) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: ChoiceChip(
                      label: SizedBox(
                        width: double.infinity,
                        child: Text(answer, textAlign: TextAlign.center),
                      ),
                      selected: selected == answer,
                      selectedColor: AppColors.cream,
                      backgroundColor: Colors.white,
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: BorderSide(
                        color: selected == answer
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                      onSelected: (_) => onSelected(answer),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        if (submitted) ...[
          const SizedBox(height: 5),
          Text(
            selected == 'Pp'
                ? 'Correct! Pp contains two different alleles.'
                : 'Not quite. Heterozygous means two different alleles: Pp.',
            style: TextStyle(
              color: selected == 'Pp' ? AppColors.success : AppColors.error,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
        const SizedBox(height: 7),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: onSubmit,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              minimumSize: const Size.fromHeight(36),
            ),
            child: const Text('Submit Answer'),
          ),
        ),
      ],
    ),
  );
}
