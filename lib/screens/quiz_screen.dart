import 'package:flutter/material.dart';

import '../components/common.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class QuizHub extends StatefulWidget {
  const QuizHub({super.key});

  @override
  State<QuizHub> createState() => _QuizHubState();
}

class _QuizHubState extends State<QuizHub> {
  String? difficulty;
  int? level;

  List<QuizQuestion> _questionsFor(
    String selectedDifficulty,
    int selectedLevel,
  ) {
    return quizActivitiesByDifficulty[selectedDifficulty]![selectedLevel - 1]
        .questions;
  }

  void _changeDifficulty() => setState(() {
    difficulty = null;
    level = null;
  });

  @override
  Widget build(BuildContext context) {
    if (difficulty == null) return _difficultySelection();
    if (level == null) return _levelSelection();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
          child: Row(
            children: [
              TextButton.icon(
                onPressed: () => setState(() => level = null),
                icon: const Icon(Icons.arrow_back, size: 17),
                label: const Text('Levels'),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _changeDifficulty,
                icon: const Icon(Icons.tune, size: 17),
                label: const Text('Difficulty'),
              ),
            ],
          ),
        ),
        Expanded(
          child: QuizScreen(
            key: ValueKey('$difficulty-$level'),
            title:
                '$difficulty • ${quizActivitiesByDifficulty[difficulty!]![level! - 1].title}',
            questions: _questionsFor(difficulty!, level!),
          ),
        ),
      ],
    );
  }

  Widget _difficultySelection() => SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose a Difficulty',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 4),
        const Text(
          'Each difficulty contains activities with clustered questions.',
          style: TextStyle(color: AppColors.secondary),
        ),
        const SizedBox(height: 16),
        _DifficultyCard(
          title: 'Beginner',
          description: 'Core terms and introductory genetics concepts.',
          icon: Icons.eco_outlined,
          color: AppColors.sage,
          onTap: () => setState(() => difficulty = 'Beginner'),
        ),
        const SizedBox(height: 9),
        _DifficultyCard(
          title: 'Intermediate',
          description: 'Genotypes, crosses, and probability questions.',
          icon: Icons.trending_up_rounded,
          color: AppColors.nude,
          onTap: () => setState(() => difficulty = 'Intermediate'),
        ),
        const SizedBox(height: 9),
        _DifficultyCard(
          title: 'Advanced',
          description: 'Challenging crosses and ABO inheritance.',
          icon: Icons.workspace_premium_outlined,
          color: AppColors.lightBrown,
          onTap: () => setState(() => difficulty = 'Advanced'),
        ),
      ],
    ),
  );

  Widget _levelSelection() {
    final activities = quizActivitiesByDifficulty[difficulty!]!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$difficulty Quizzes',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Text(
                      'Choose a question set.',
                      style: TextStyle(color: AppColors.secondary),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Change difficulty',
                onPressed: _changeDifficulty,
                icon: const Icon(Icons.tune, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.22,
            ),
            itemCount: activities.length,
            itemBuilder: (context, index) => SoftCard(
              onTap: activities[index].questions.isEmpty
                  ? null
                  : () => setState(() => level = index + 1),
              padding: const EdgeInsets.all(12),
              color: index == activities.length - 1
                  ? AppColors.cream
                  : Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 17,
                        backgroundColor: index == activities.length - 1
                            ? AppColors.primary
                            : AppColors.sage,
                        foregroundColor: index == activities.length - 1
                            ? Colors.white
                            : AppColors.success,
                        child: Text(
                          String.fromCharCode(65 + index),
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    activities[index].title,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  Text(
                    'Activity ${String.fromCharCode(65 + index)}',
                    style: const TextStyle(
                      color: AppColors.secondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${activities[index].questions.length} questions',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 10,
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
}

class _DifficultyCard extends StatelessWidget {
  const _DifficultyCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });
  final String title, description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SoftCard(
    onTap: onTap,
    padding: const EdgeInsets.all(12),
    child: Row(
      children: [
        CircleAvatar(
          radius: 21,
          backgroundColor: color,
          child: Icon(icon, color: AppColors.dark),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 7),
                  const Text(
                    '5 LEVELS',
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const Icon(Icons.chevron_right, color: AppColors.primary),
      ],
    ),
  );
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, this.title = 'Quiz', this.questions});
  final String title;
  final List<QuizQuestion>? questions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0, score = 0;
  String? selected;
  List<QuizQuestion> get questions => widget.questions ?? quizQuestions;

  void _select(String answer) {
    if (selected != null) return;
    setState(() {
      selected = answer;
      if (answer == questions[index].answer) score++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[index];
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SoftCard(
              color: AppColors.dark,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Text(
                          'Score $score',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: (index + 1) / questions.length,
                          minHeight: 6,
                          color: AppColors.nude,
                          backgroundColor: AppColors.primary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(width: 9),
                      Text(
                        '${index + 1}/${questions.length}',
                        style: const TextStyle(
                          color: AppColors.nude,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SoftCard(
              color: Colors.white,
              padding: const EdgeInsets.all(18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.sage,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'QUESTION',
                          style: TextStyle(
                            color: AppColors.success,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          question.question,
                          style: const TextStyle(
                            color: AppColors.dark,
                            fontSize: 19,
                            fontWeight: FontWeight.w900,
                            height: 1.32,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            ...List.generate(
              question.options.length,
              (optionIndex) => _AnswerTile(
                letter: String.fromCharCode(65 + optionIndex),
                text: question.options[optionIndex],
                selected: selected == question.options[optionIndex],
                revealCorrect:
                    selected != null &&
                    question.options[optionIndex] == question.answer,
                wrong:
                    selected == question.options[optionIndex] &&
                    selected != question.answer,
                onTap: () => _select(question.options[optionIndex]),
              ),
            ),
            if (selected != null) ...[
              const SizedBox(height: 10),
              SoftCard(
                color: selected == question.answer
                    ? AppColors.sage
                    : const Color(0xFFF7DEDE),
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      selected == question.answer
                          ? Icons.check_circle
                          : Icons.info_outline,
                      color: selected == question.answer
                          ? AppColors.success
                          : AppColors.error,
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        '${selected == question.answer ? 'Correct!' : 'The answer is ${question.answer}.'} ${question.explanation}',
                        style: const TextStyle(fontSize: 12, height: 1.35),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: index == questions.length - 1
                    ? 'Restart Quiz'
                    : 'Next Question',
                onPressed: () => setState(() {
                  if (index == questions.length - 1) {
                    index = 0;
                    score = 0;
                  } else {
                    index++;
                  }
                  selected = null;
                }),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    required this.letter,
    required this.text,
    required this.selected,
    required this.revealCorrect,
    required this.wrong,
    required this.onTap,
  });
  final String letter, text;
  final bool selected, revealCorrect, wrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = revealCorrect
        ? AppColors.sage
        : wrong
        ? const Color(0xFFF7DEDE)
        : selected
        ? AppColors.cream
        : Colors.white;
    final border = revealCorrect
        ? AppColors.success
        : wrong
        ? AppColors.error
        : selected
        ? AppColors.primary
        : AppColors.border;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: border, width: selected ? 1.6 : 1),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: selected || revealCorrect
                      ? border
                      : AppColors.cream,
                  foregroundColor: selected || revealCorrect
                      ? Colors.white
                      : AppColors.primary,
                  child: Text(
                    letter,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                if (revealCorrect)
                  const Icon(Icons.check_circle, color: AppColors.success),
                if (wrong) const Icon(Icons.cancel, color: AppColors.error),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
