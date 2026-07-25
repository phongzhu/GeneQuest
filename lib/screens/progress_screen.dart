import 'package:flutter/material.dart';

import '../components/common.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const ScreenHeader(title: 'Progress'),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _OverallProgressCard(
              onContinue: () =>
                  Navigator.popUntil(context, (route) => route.isFirst),
            ),
            const SizedBox(height: 20),
            const _Title('Learning Summary'),
            const SizedBox(height: 9),
            const Row(
              children: [
                _SummaryTile(Icons.trending_up_rounded, '84%', 'Quiz Average'),
                SizedBox(width: 9),
                _SummaryTile(
                  Icons.local_fire_department_outlined,
                  '3 days',
                  'Study Streak',
                ),
                SizedBox(width: 9),
                _SummaryTile(Icons.fact_check_outlined, '12', 'Quizzes Taken'),
              ],
            ),
            const SizedBox(height: 20),
            const _Title('Weekly Activity'),
            const SizedBox(height: 9),
            const _WeeklyActivityCard(),
            const SizedBox(height: 20),
            const Row(
              children: [
                _Title('Lesson Progress'),
                Spacer(),
                Text(
                  'Temporary data',
                  style: TextStyle(color: AppColors.secondary, fontSize: 11),
                ),
              ],
            ),
            const SizedBox(height: 9),
            const _LessonProgressCard(),
          ],
        ),
      ),
    ),
  );
}

class _OverallProgressCard extends StatelessWidget {
  const _OverallProgressCard({required this.onContinue});
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: AppColors.dark,
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Color(0x283F2A20),
          blurRadius: 12,
          offset: Offset(0, 5),
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'OVERALL COURSE PROGRESS',
                style: TextStyle(
                  color: AppColors.nude,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: .6,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                '50% Complete',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '6 of 12 lessons completed',
                style: TextStyle(color: AppColors.nude, fontSize: 12),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: onContinue,
                iconAlignment: IconAlignment.end,
                icon: const Icon(Icons.arrow_forward, size: 17),
                label: const Text('Continue Learning'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.background,
                  foregroundColor: AppColors.dark,
                  minimumSize: const Size(0, 36),
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 15),
        SizedBox(
          width: 92,
          height: 92,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: .5,
                strokeWidth: 10,
                backgroundColor: AppColors.primary,
                color: AppColors.cream,
              ),
              Text(
                '50%',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Title extends StatelessWidget {
  const _Title(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      color: AppColors.dark,
      fontSize: 18,
      fontWeight: FontWeight.w900,
    ),
  );
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile(this.icon, this.value, this.label);
  final IconData icon;
  final String value, label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: SoftCard(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 4),
      child: Column(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.sage,
            child: Icon(icon, color: AppColors.success, size: 20),
          ),
          const SizedBox(height: 7),
          FittedBox(
            child: Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
          ),
          FittedBox(
            child: Text(
              label,
              style: const TextStyle(color: AppColors.secondary, fontSize: 10),
            ),
          ),
        ],
      ),
    ),
  );
}

class _WeeklyActivityCard extends StatelessWidget {
  const _WeeklyActivityCard();

  @override
  Widget build(BuildContext context) {
    const values = [.55, .8, .42, .95, .67, .32, .72];
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return SoftCard(
      child: Row(
        children: [
          const SizedBox(
            width: 92,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '4.5 hrs',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                ),
                Text(
                  'Total study time',
                  style: TextStyle(color: AppColors.secondary, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 92,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(
                  values.length,
                  (index) => Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 15,
                          height: values[index] * 62,
                          decoration: BoxDecoration(
                            color: index == 6
                                ? AppColors.success
                                : AppColors.primary,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(days[index], style: const TextStyle(fontSize: 10)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonProgressCard extends StatelessWidget {
  const _LessonProgressCard();

  @override
  Widget build(BuildContext context) => const SoftCard(
    child: Column(
      children: [
        _LessonRow('Introduction to Genetics', 1, 'Completed'),
        Divider(color: AppColors.border),
        _LessonRow('Traits and Alleles', 1, 'Completed'),
        Divider(color: AppColors.border),
        _LessonRow('Genotype and Phenotype', .7, 'In Progress'),
        Divider(color: AppColors.border),
        _LessonRow('Dominant and Recessive Alleles', .6, 'In Progress'),
      ],
    ),
  );
}

class _LessonRow extends StatelessWidget {
  const _LessonRow(this.title, this.progress, this.status);
  final String title, status;
  final double progress;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      children: [
        Expanded(
          flex: 5,
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
        ),
        SizedBox(
          width: 35,
          child: Text(
            '${(progress * 100).round()}%',
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
          ),
        ),
        Expanded(
          flex: 3,
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            color: progress == 1 ? AppColors.success : AppColors.primary,
            backgroundColor: AppColors.cream,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(width: 7),
        Icon(
          progress == 1 ? Icons.check_circle : Icons.schedule,
          color: progress == 1 ? AppColors.success : AppColors.lightBrown,
          size: 17,
          semanticLabel: status,
        ),
      ],
    ),
  );
}
