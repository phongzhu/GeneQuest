import 'package:flutter/material.dart';
import '../components/common.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../services/lesson_content_service.dart';
import '../theme/app_theme.dart';
import 'quiz_screen.dart';

class LessonsScreen extends StatefulWidget {
  const LessonsScreen({super.key});
  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  String query = '';
  String statusFilter = 'All';
  String difficultyFilter = 'All';
  int innerTab = 0;

  bool _isUnlocked(int index) =>
      index == 0 || lessons.take(index).every((item) => item.progress == 1);

  String _statusFor(int index) {
    if (lessons[index].progress == 1) return 'Finished';
    if (_isUnlocked(index) && lessons[index].progress > 0) {
      return 'In Progress';
    }
    return 'Not Yet Taken';
  }

  Future<void> _showFilters() async {
    var draftStatus = statusFilter;
    var draftDifficulty = difficultyFilter;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setModalState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Filter Lessons',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const Text(
                  'LEARNING STATUS',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: .8,
                  ),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        ['All', 'Finished', 'In Progress', 'Not Yet Taken']
                            .map(
                              (value) => Padding(
                                padding: const EdgeInsets.only(right: 7),
                                child: ChoiceChip(
                                  label: Text(value),
                                  selected: draftStatus == value,
                                  selectedColor: AppColors.nude,
                                  onSelected: (_) =>
                                      setModalState(() => draftStatus = value),
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'DIFFICULTY',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: .8,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 7,
                  children: ['All', 'Beginner', 'Intermediate']
                      .map(
                        (value) => ChoiceChip(
                          label: Text(value),
                          selected: draftDifficulty == value,
                          selectedColor: AppColors.sage,
                          onSelected: (_) =>
                              setModalState(() => draftDifficulty = value),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton(
                        label: 'Clear',
                        onPressed: () => setModalState(() {
                          draftStatus = 'All';
                          draftDifficulty = 'All';
                        }),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: PrimaryButton(
                        label: 'Apply',
                        icon: Icons.check,
                        onPressed: () {
                          setState(() {
                            statusFilter = draftStatus;
                            difficultyFilter = draftDifficulty;
                          });
                          Navigator.pop(sheetContext);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shown =
        List.generate(
          lessons.length,
          (index) => (lesson: lessons[index], index: index),
        ).where((entry) {
          final queryMatch = entry.lesson.title.toLowerCase().contains(
            query.toLowerCase(),
          );
          final statusMatch =
              statusFilter == 'All' || _statusFor(entry.index) == statusFilter;
          final difficultyMatch =
              difficultyFilter == 'All' ||
              entry.lesson.difficulty == difficultyFilter;
          return queryMatch && statusMatch && difficultyMatch;
        }).toList();
    return SafeArea(
      child: Column(
        children: [
          _LearnTabs(
            selectedIndex: innerTab,
            onSelected: (value) => setState(() => innerTab = value),
          ),
          if (innerTab == 0)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: TextField(
                        onChanged: (value) => setState(() => query = value),
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                          prefixIcon: Icon(Icons.search, size: 21),
                          hintText: 'Search lessons',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Badge(
                      isLabelVisible:
                          statusFilter != 'All' || difficultyFilter != 'All',
                      child: OutlinedButton(
                        onPressed: _showFilters,
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: AppColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Icon(
                          Icons.tune_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (innerTab == 0)
            Expanded(
              child: shown.isEmpty
                  ? const Center(child: Text('No lessons match your search.'))
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                      itemCount: shown.length,
                      itemBuilder: (c, i) {
                        final entry = shown[i];
                        final unlocked = _isUnlocked(entry.index);
                        return LessonCard(
                          lesson: entry.lesson,
                          index: entry.index,
                          locked: !unlocked,
                          status: _statusFor(entry.index),
                          onTap: unlocked
                              ? () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => LessonDetailScreen(
                                      lesson: entry.lesson,
                                      number: entry.index + 1,
                                    ),
                                  ),
                                )
                              : null,
                        );
                      },
                    ),
            ),
          if (innerTab == 1) const Expanded(child: QuizHub()),
        ],
      ),
    );
  }
}

class _LearnTabs extends StatelessWidget {
  const _LearnTabs({required this.selectedIndex, required this.onSelected});
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Container(
    height: 48,
    color: Colors.white,
    child: Row(
      children: List.generate(2, (index) {
        final selected = selectedIndex == index;
        return Expanded(
          child: InkWell(
            onTap: () => onSelected(index),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 220),
                      style: TextStyle(
                        color: selected ? AppColors.dark : AppColors.secondary,
                        fontSize: 14,
                        fontWeight: selected
                            ? FontWeight.w800
                            : FontWeight.w600,
                      ),
                      child: Text(index == 0 ? 'Lessons' : 'Quiz'),
                    ),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  height: 3,
                  margin: EdgeInsets.symmetric(horizontal: selected ? 20 : 52),
                  color: selected ? AppColors.primary : Colors.transparent,
                ),
              ],
            ),
          ),
        );
      }),
    ),
  );
}

class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({
    super.key,
    required this.lesson,
    required this.number,
  });
  final Lesson lesson;
  final int number;

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  late Future<LiveLessonContent> content;
  bool started = false;

  @override
  void initState() {
    super.initState();
    content = const LessonContentService().fetch(widget.lesson.title);
  }

  void retry() => setState(() {
    content = const LessonContentService().fetch(widget.lesson.title);
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: ScreenHeader(title: 'Lesson ${widget.number}'),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 30),
        child: started
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton.icon(
                    onPressed: () => setState(() => started = false),
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('Lesson overview'),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppColors.sage,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.auto_stories_outlined,
                          color: AppColors.success,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'MENDELIAN GENETICS',
                              style: TextStyle(
                                color: AppColors.success,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: .8,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.lesson.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 23,
                                height: 1.15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 7,
                    children: [
                      _LessonChip(
                        icon: Icons.signal_cellular_alt,
                        text: widget.lesson.difficulty,
                      ),
                      _LessonChip(
                        icon: Icons.schedule,
                        text: '${widget.lesson.minutes} min',
                      ),
                      _LessonChip(
                        icon: Icons.cloud_outlined,
                        text: 'Live reference',
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SoftCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Lesson progress',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const Spacer(),
                            Text(
                              '${(widget.lesson.progress * 100).round()}%',
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: widget.lesson.progress,
                          minHeight: 7,
                          backgroundColor: AppColors.cream,
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Learning path',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 9),
                  ...List.generate(
                    lessonDetailedSections[widget.lesson.title]?.length ?? 0,
                    (index) {
                      final section =
                          lessonDetailedSections[widget.lesson.title]![index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _LessonUnitCard(
                          number: index + 1,
                          section: section,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Authoritative reference',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 9),
                  FutureBuilder<LiveLessonContent>(
                    future: content,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const _LessonLoadingCard();
                      }
                      if (snapshot.hasError || snapshot.data == null) {
                        return _OfflineLessonCard(
                          content: widget.lesson.content,
                          onRetry: retry,
                        );
                      }
                      return _LiveLessonCard(content: snapshot.data!);
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Key idea',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 9),
                  SoftCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Text(
                            widget.lesson.description,
                            style: const TextStyle(fontSize: 14, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  PrimaryButton(
                    label: 'Practice This Lesson',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            LessonPracticeScreen(lesson: widget.lesson),
                      ),
                    ),
                  ),
                ],
              )
            : _LessonOverview(
                lesson: widget.lesson,
                content: content,
                onStart: () => setState(() => started = true),
                onRetry: retry,
              ),
      ),
    ),
  );
}

class _LessonOverview extends StatelessWidget {
  const _LessonOverview({
    required this.lesson,
    required this.content,
    required this.onStart,
    required this.onRetry,
  });
  final Lesson lesson;
  final Future<LiveLessonContent> content;
  final VoidCallback onStart, onRetry;

  @override
  Widget build(BuildContext context) {
    final sections = lessonDetailedSections[lesson.title] ?? const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FutureBuilder<LiveLessonContent>(
          future: content,
          builder: (context, snapshot) {
            final imageUrl = snapshot.data?.thumbnailUrl;
            if (imageUrl == null) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: SoftCard(
                padding: const EdgeInsets.all(10),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  height: 190,
                  fit: BoxFit.contain,
                  errorBuilder: (_, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
            );
          },
        ),
        const Text(
          'LESSON OVERVIEW',
          style: TextStyle(
            color: AppColors.success,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: .8,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          lesson.title,
          style: const TextStyle(
            color: AppColors.dark,
            fontSize: 25,
            fontWeight: FontWeight.w900,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          lesson.description,
          style: const TextStyle(
            color: AppColors.secondary,
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 7,
          children: [
            _LessonChip(
              icon: Icons.signal_cellular_alt,
              text: lesson.difficulty,
            ),
            _LessonChip(icon: Icons.schedule, text: '${lesson.minutes} min'),
            _LessonChip(
              icon: Icons.menu_book_outlined,
              text: '${sections.length} units',
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          'What you’ll learn',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 9),
        SoftCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: List.generate(
              sections.length,
              (index) => Padding(
                padding: EdgeInsets.only(
                  bottom: index == sections.length - 1 ? 0 : 12,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: AppColors.sage,
                      foregroundColor: AppColors.success,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        sections[index].title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        FutureBuilder<LiveLessonContent>(
          future: content,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const _LessonLoadingCard();
            }
            if (snapshot.hasError || snapshot.data == null) {
              return _OfflineLessonCard(
                content: 'The detailed lesson remains available offline.',
                onRetry: onRetry,
              );
            }
            return SoftCard(
              color: AppColors.sage,
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.verified_outlined, color: AppColors.success),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'NIH / NHGRI reference available',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          snapshot.data!.description,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: 'Start Lesson',
          icon: Icons.play_arrow_rounded,
          onPressed: onStart,
        ),
      ],
    );
  }
}

class _LessonChip extends StatelessWidget {
  const _LessonChip({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Chip(
    visualDensity: VisualDensity.compact,
    backgroundColor: Colors.white,
    side: const BorderSide(color: AppColors.border),
    avatar: Icon(icon, size: 15, color: AppColors.primary),
    label: Text(text, style: const TextStyle(fontSize: 10)),
  );
}

class _LessonUnitCard extends StatelessWidget {
  const _LessonUnitCard({required this.number, required this.section});
  final int number;
  final LessonSection section;

  @override
  Widget build(BuildContext context) => SoftCard(
    color: Colors.white,
    padding: const EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.sage,
              foregroundColor: AppColors.success,
              child: Text(
                '$number',
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                section.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 11),
        Text(
          section.content,
          style: const TextStyle(fontSize: 14, height: 1.55),
        ),
        if (section.example != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.circular(8),
              border: const Border(
                left: BorderSide(color: AppColors.primary, width: 3),
              ),
            ),
            child: Text(
              'Example: ${section.example}',
              style: const TextStyle(fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ],
    ),
  );
}

class _LiveLessonCard extends StatelessWidget {
  const _LiveLessonCard({required this.content});
  final LiveLessonContent content;

  @override
  Widget build(BuildContext context) => SoftCard(
    padding: EdgeInsets.zero,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (content.thumbnailUrl != null)
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: Image.network(
              content.thumbnailUrl!,
              width: double.infinity,
              height: 210,
              fit: BoxFit.contain,
              errorBuilder: (_, error, stackTrace) => const SizedBox.shrink(),
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.public, size: 18, color: AppColors.success),
                  const SizedBox(width: 7),
                  const Expanded(
                    child: Text(
                      'LIVE REFERENCE • NIH / NHGRI',
                      style: TextStyle(
                        color: AppColors.success,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: .5,
                      ),
                    ),
                  ),
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                content.description,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                content.extract,
                style: const TextStyle(fontSize: 14, height: 1.55),
              ),
              const SizedBox(height: 12),
              const Divider(color: AppColors.border),
              const SizedBox(height: 7),
              const Text(
                'Source',
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              SelectableText(
                content.sourceUrl,
                style: const TextStyle(color: AppColors.primary, fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _LessonLoadingCard extends StatelessWidget {
  const _LessonLoadingCard();

  @override
  Widget build(BuildContext context) => const SoftCard(
    padding: EdgeInsets.all(18),
    child: Column(
      children: [
        LinearProgressIndicator(
          color: AppColors.primary,
          backgroundColor: AppColors.cream,
        ),
        SizedBox(height: 14),
        Text(
          'Loading current reference content…',
          style: TextStyle(color: AppColors.secondary),
        ),
      ],
    ),
  );
}

class _OfflineLessonCard extends StatelessWidget {
  const _OfflineLessonCard({required this.content, required this.onRetry});
  final String content;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => SoftCard(
    color: AppColors.cream,
    padding: const EdgeInsets.all(15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.cloud_off_outlined, color: AppColors.secondary),
            SizedBox(width: 8),
            Text(
              'Offline lesson content',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 11),
        Text(content, style: const TextStyle(fontSize: 14, height: 1.5)),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text('Try live content again'),
        ),
      ],
    ),
  );
}

class LessonPracticeScreen extends StatelessWidget {
  const LessonPracticeScreen({super.key, required this.lesson});
  final Lesson lesson;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const ScreenHeader(title: 'Lesson Practice'),
    body: QuizScreen(
      title: lesson.title,
      questions: lessonQuizQuestions[lesson.title] ?? quizQuestions,
    ),
  );
}
