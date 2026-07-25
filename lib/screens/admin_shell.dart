import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../components/common.dart';
import '../components/animated_bottom_navigation.dart';
import '../data/admin_store.dart';
import '../data/family_data.dart';
import '../data/mock_data.dart';
import '../models/family_profile.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _AdminOverview(onNavigate: (value) => setState(() => index = value)),
      const _LessonManager(),
      const _QuizManager(),
      const _FamilyManager(),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'GeneQuest Admin',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
            Text('Content management', style: TextStyle(fontSize: 10)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Log out',
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (_) => false,
            ),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: AnimatedBottomNavigation(
        selectedIndex: index,
        onSelected: (value) => setState(() => index = value),
        items: const [
          GeneQuestNavItem(
            label: 'Overview',
            icon: Icons.dashboard_outlined,
            selectedIcon: Icons.dashboard,
          ),
          GeneQuestNavItem(
            label: 'Lessons',
            icon: Icons.menu_book_outlined,
            selectedIcon: Icons.menu_book,
          ),
          GeneQuestNavItem(
            label: 'Quizzes',
            icon: Icons.quiz_outlined,
            selectedIcon: Icons.quiz,
          ),
          GeneQuestNavItem(
            label: 'Families',
            icon: Icons.family_restroom_outlined,
            selectedIcon: Icons.family_restroom,
          ),
        ],
      ),
    );
  }
}

class _AdminOverview extends StatelessWidget {
  const _AdminOverview({required this.onNavigate});
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text(
        'Content overview',
        style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900),
      ),
      const Text(
        'Everything published here becomes available in the student experience.',
        style: TextStyle(color: AppColors.secondary),
      ),
      const SizedBox(height: 16),
      _AdminModuleCard(
        icon: Icons.menu_book,
        title: 'Lessons',
        count: lessons.length,
        subtitle: 'Create lessons and attach learning materials',
        onTap: () => onNavigate(1),
      ),
      _AdminModuleCard(
        icon: Icons.quiz,
        title: 'Quiz questions',
        count: quizActivitiesByDifficulty.values
            .expand((activities) => activities)
            .fold(0, (sum, activity) => sum + activity.questions.length),
        subtitle: 'Manage questions by difficulty',
        onTap: () => onNavigate(2),
      ),
      _AdminModuleCard(
        icon: Icons.family_restroom,
        title: 'Families',
        count: fictionalFamilies.length,
        subtitle: 'Manage simulation parent profiles',
        onTap: () => onNavigate(3),
      ),
      const EducationalDisclaimer(
        text:
            'This is a session-based prototype admin workspace. Connect a protected backend before using it with real accounts or production content.',
      ),
    ],
  );
}

class _AdminModuleCard extends StatelessWidget {
  const _AdminModuleCard({
    required this.icon,
    required this.title,
    required this.count,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final String title, subtitle;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SoftCard(
    onTap: onTap,
    child: Row(
      children: [
        CircleAvatar(
          backgroundColor: AppColors.sage,
          foregroundColor: AppColors.primary,
          child: Icon(icon),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        Text(
          '$count',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
          ),
        ),
        const Icon(Icons.chevron_right),
      ],
    ),
  );
}

class _LessonManager extends StatefulWidget {
  const _LessonManager();
  @override
  State<_LessonManager> createState() => _LessonManagerState();
}

class _LessonManagerState extends State<_LessonManager> {
  Future<void> _edit([int? index]) async {
    final result = await showDialog<_LessonDraft>(
      context: context,
      builder: (_) =>
          _LessonEditor(initial: index == null ? null : lessons[index]),
    );
    if (result == null) return;
    setState(() {
      if (index == null) {
        lessons.add(result.lesson);
      } else {
        final oldTitle = lessons[index].title;
        lessons[index] = result.lesson;
        if (oldTitle != result.lesson.title) {
          final material = AdminStore.instance.lessonMaterials.remove(oldTitle);
          if (material != null) {
            AdminStore.instance.lessonMaterials[result.lesson.title] = material;
          }
        }
      }
      if (result.material != null) {
        AdminStore.instance.lessonMaterials[result.lesson.title] =
            result.material!;
      }
    });
  }

  void _delete(int index) => setState(() {
    AdminStore.instance.lessonMaterials.remove(lessons[index].title);
    lessonQuizQuestions.remove(lessons[index].title);
    lessons.removeAt(index);
  });

  @override
  Widget build(BuildContext context) => _ManagerPage(
    title: 'Lessons',
    subtitle: '${lessons.length} published lessons',
    onAdd: () => _edit(),
    children: List.generate(lessons.length, (index) {
      final lesson = lessons[index];
      final upload = AdminStore.instance.lessonMaterials[lesson.title];
      return _ManageCard(
        title: lesson.title,
        subtitle:
            '${lesson.difficulty} · ${lesson.minutes} min${upload == null ? '' : ' · ${upload.split(Platform.pathSeparator).last}'}',
        icon: Icons.menu_book_outlined,
        onEdit: () => _edit(index),
        onDelete: () => _delete(index),
      );
    }),
  );
}

class _LessonDraft {
  const _LessonDraft(this.lesson, this.material);
  final Lesson lesson;
  final String? material;
}

class _LessonEditor extends StatefulWidget {
  const _LessonEditor({this.initial});
  final Lesson? initial;
  @override
  State<_LessonEditor> createState() => _LessonEditorState();
}

class _LessonEditorState extends State<_LessonEditor> {
  late final title = TextEditingController(text: widget.initial?.title);
  late final description = TextEditingController(
    text: widget.initial?.description,
  );
  late final minutes = TextEditingController(
    text: '${widget.initial?.minutes ?? 10}',
  );
  late final content = TextEditingController(text: widget.initial?.content);
  late String difficulty = widget.initial?.difficulty ?? 'Beginner';
  String? material;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.initial == null ? 'Add lesson' : 'Edit lesson'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: title,
            decoration: const InputDecoration(labelText: 'Lesson title'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: description,
            decoration: const InputDecoration(labelText: 'Short description'),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: difficulty,
            decoration: const InputDecoration(labelText: 'Difficulty'),
            items: ['Beginner', 'Intermediate', 'Advanced']
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
            onChanged: (value) => setState(() => difficulty = value!),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: minutes,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Minutes'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: content,
            minLines: 4,
            maxLines: 7,
            decoration: const InputDecoration(labelText: 'Lesson content'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () async {
              final picked = await FilePicker.platform.pickFiles(
                type: FileType.custom,
                allowedExtensions: [
                  'pdf',
                  'doc',
                  'docx',
                  'ppt',
                  'pptx',
                  'png',
                  'jpg',
                ],
              );
              if (picked?.files.single.path != null) {
                setState(() => material = picked!.files.single.path);
              }
            },
            icon: const Icon(Icons.upload_file),
            label: Text(
              material == null
                  ? 'Upload material'
                  : material!.split(Platform.pathSeparator).last,
            ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () {
          if (title.text.trim().isEmpty || content.text.trim().isEmpty) return;
          Navigator.pop(
            context,
            _LessonDraft(
              Lesson(
                title.text.trim(),
                description.text.trim(),
                difficulty,
                int.tryParse(minutes.text) ?? 10,
                widget.initial?.progress ?? 0,
                content.text.trim(),
              ),
              material,
            ),
          );
        },
        child: const Text('Save lesson'),
      ),
    ],
  );
}

class _QuizManager extends StatefulWidget {
  const _QuizManager();
  @override
  State<_QuizManager> createState() => _QuizManagerState();
}

class _QuizManagerState extends State<_QuizManager> {
  String difficulty = 'Beginner';
  int selectedActivity = 0;
  List<QuizActivity> get activities =>
      quizActivitiesByDifficulty.putIfAbsent(difficulty, () => []);
  QuizActivity? get activity =>
      activities.isEmpty ? null : activities[selectedActivity];
  List<QuizQuestion> get questions => activity?.questions ?? [];

  Future<String?> _activityName(String title, [String initial = '']) {
    final controller = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Activity name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _addActivity() async {
    final defaultName = 'Set ${String.fromCharCode(65 + activities.length)}';
    final name = await _activityName('Add quiz activity', defaultName);
    if (name == null || name.isEmpty) return;
    setState(() {
      activities.add(QuizActivity(title: name, questions: []));
      selectedActivity = activities.length - 1;
    });
  }

  Future<void> _renameActivity() async {
    if (activity == null) return;
    final name = await _activityName('Rename activity', activity!.title);
    if (name == null || name.isEmpty) return;
    setState(() => activity!.title = name);
  }

  void _deleteActivity() {
    if (activity == null) return;
    setState(() {
      activities.removeAt(selectedActivity);
      selectedActivity = activities.isEmpty
          ? 0
          : selectedActivity.clamp(0, activities.length - 1);
    });
  }

  Future<void> _edit([int? index]) async {
    final value = await showDialog<QuizQuestion>(
      context: context,
      builder: (_) =>
          _QuizEditor(initial: index == null ? null : questions[index]),
    );
    if (value == null) return;
    setState(
      () => index == null ? questions.add(value) : questions[index] = value,
    );
  }

  @override
  Widget build(BuildContext context) => _ManagerPage(
    title: 'Quizzes',
    subtitle: 'Difficulty → activity set → clustered questions',
    onAdd: activity == null ? _addActivity : () => _edit(),
    header: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          initialValue: difficulty,
          decoration: const InputDecoration(labelText: 'Difficulty'),
          items: ['Beginner', 'Intermediate', 'Advanced']
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: (value) => setState(() {
            difficulty = value!;
            selectedActivity = 0;
          }),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Quiz activities',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
              ),
            ),
            IconButton(
              tooltip: 'Add activity',
              onPressed: _addActivity,
              icon: const Icon(Icons.add_circle_outline),
            ),
            IconButton(
              tooltip: 'Rename selected activity',
              onPressed: activity == null ? null : _renameActivity,
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: 'Delete selected activity',
              onPressed: activity == null ? null : _deleteActivity,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
        SizedBox(
          height: 48,
          child: activities.isEmpty
              ? const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('No activities. Add Set A to begin.'),
                )
              : ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: activities.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 7),
                  itemBuilder: (context, index) => ChoiceChip(
                    selected: selectedActivity == index,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: selectedActivity == index
                          ? Colors.white
                          : AppColors.dark,
                      fontWeight: FontWeight.w800,
                    ),
                    label: Text(
                      '${activities[index].title} · ${activities[index].questions.length}',
                    ),
                    onSelected: (_) => setState(() => selectedActivity = index),
                  ),
                ),
        ),
        if (activity != null)
          Text(
            'Questions inside ${activity!.title}',
            style: const TextStyle(color: AppColors.secondary, fontSize: 11),
          ),
      ],
    ),
    children: List.generate(
      questions.length,
      (index) => _ManageCard(
        title: questions[index].question,
        subtitle: 'Answer: ${questions[index].answer}',
        icon: Icons.quiz_outlined,
        onEdit: () => _edit(index),
        onDelete: () => setState(() => questions.removeAt(index)),
      ),
    ),
  );
}

class _QuizEditor extends StatefulWidget {
  const _QuizEditor({this.initial});
  final QuizQuestion? initial;
  @override
  State<_QuizEditor> createState() => _QuizEditorState();
}

class _QuizEditorState extends State<_QuizEditor> {
  late final question = TextEditingController(text: widget.initial?.question);
  late final options = List.generate(
    4,
    (index) => TextEditingController(
      text: widget.initial != null && index < widget.initial!.options.length
          ? widget.initial!.options[index]
          : '',
    ),
  );
  late final answer = TextEditingController(text: widget.initial?.answer);
  late final explanation = TextEditingController(
    text: widget.initial?.explanation,
  );

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.initial == null ? 'Add question' : 'Edit question'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: question,
            decoration: const InputDecoration(labelText: 'Question'),
          ),
          ...List.generate(
            4,
            (index) => Padding(
              padding: const EdgeInsets.only(top: 8),
              child: TextField(
                controller: options[index],
                decoration: InputDecoration(
                  labelText: 'Option ${String.fromCharCode(65 + index)}',
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: answer,
            decoration: const InputDecoration(
              labelText: 'Correct answer (exact option text)',
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: explanation,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'Answer explanation'),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () {
          final choices = options
              .map((item) => item.text.trim())
              .where((item) => item.isNotEmpty)
              .toList();
          if (question.text.trim().isEmpty ||
              choices.length < 2 ||
              !choices.contains(answer.text.trim())) {
            return;
          }
          Navigator.pop(
            context,
            QuizQuestion(
              question.text.trim(),
              choices,
              answer.text.trim(),
              explanation.text.trim(),
            ),
          );
        },
        child: const Text('Save question'),
      ),
    ],
  );
}

class _FamilyManager extends StatefulWidget {
  const _FamilyManager();
  @override
  State<_FamilyManager> createState() => _FamilyManagerState();
}

class _FamilyManagerState extends State<_FamilyManager> {
  Future<void> _edit([int? index]) async {
    final value = await showDialog<FamilyProfile>(
      context: context,
      builder: (_) => _FamilyEditor(
        initial: index == null ? null : fictionalFamilies[index],
      ),
    );
    if (value == null) return;
    setState(
      () => index == null
          ? fictionalFamilies.add(value)
          : fictionalFamilies[index] = value,
    );
  }

  @override
  Widget build(BuildContext context) => _ManagerPage(
    title: 'Simulation families',
    subtitle: 'Parent genotypes drive student Punnett-square results',
    onAdd: () => _edit(),
    children: List.generate(
      fictionalFamilies.length,
      (index) => _ManageCard(
        title: fictionalFamilies[index].name,
        subtitle:
            '${fictionalFamilies[index].father.name} × ${fictionalFamilies[index].mother.name}',
        icon: Icons.family_restroom,
        onEdit: () => _edit(index),
        onDelete: () => setState(() => fictionalFamilies.removeAt(index)),
      ),
    ),
  );
}

class _FamilyEditor extends StatefulWidget {
  const _FamilyEditor({this.initial});
  final FamilyProfile? initial;
  @override
  State<_FamilyEditor> createState() => _FamilyEditorState();
}

class _FamilyEditorState extends State<_FamilyEditor> {
  late final name = TextEditingController(text: widget.initial?.name);
  late final description = TextEditingController(
    text: widget.initial?.description,
  );
  late final father = TextEditingController(text: widget.initial?.father.name);
  late final mother = TextEditingController(text: widget.initial?.mother.name);
  late final fatherHistory = TextEditingController(
    text: widget.initial?.father.medicalHistory,
  );
  late final motherHistory = TextEditingController(
    text: widget.initial?.mother.medicalHistory,
  );
  late String fatherBasic = widget.initial?.father.basicGenotype ?? 'Bb';
  late String motherBasic = widget.initial?.mother.basicGenotype ?? 'Bb';
  late String fatherAbo = widget.initial?.father.aboAlleles.join('/') ?? 'Iᴬ/i';
  late String motherAbo = widget.initial?.mother.aboAlleles.join('/') ?? 'Iᴮ/i';
  late String fatherCondition =
      widget.initial?.father.conditionGenotype ?? 'Nn';
  late String motherCondition =
      widget.initial?.mother.conditionGenotype ?? 'Nn';
  String? imagePath;

  List<String> _aboAlleles(String value) => value.split('/');
  String _bloodType(String value) {
    if (value.contains('Iᴬ') && value.contains('Iᴮ')) return 'Type AB';
    if (value.contains('Iᴬ')) return 'Type A';
    if (value.contains('Iᴮ')) return 'Type B';
    return 'Type O';
  }

  String _condition(String value) => value == 'nn'
      ? 'Affected in this model'
      : value == 'Nn'
      ? 'Carrier'
      : 'Unaffected, not a carrier';

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.initial == null ? 'Add family' : 'Edit family'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: name,
            decoration: const InputDecoration(labelText: 'Family name'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: description,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: 12),
          const _FormSection('Father'),
          TextField(
            controller: father,
            decoration: const InputDecoration(labelText: 'Father name'),
          ),
          const SizedBox(height: 8),
          _GenotypeDropdown(
            label: 'Basic genotype',
            value: fatherBasic,
            options: const ['BB', 'Bb', 'bb'],
            onChanged: (v) => setState(() => fatherBasic = v),
          ),
          const SizedBox(height: 8),
          _GenotypeDropdown(
            label: 'ABO genotype',
            value: fatherAbo,
            options: const ['Iᴬ/Iᴬ', 'Iᴬ/i', 'Iᴮ/Iᴮ', 'Iᴮ/i', 'Iᴬ/Iᴮ', 'i/i'],
            onChanged: (v) => setState(() => fatherAbo = v),
          ),
          const SizedBox(height: 8),
          _GenotypeDropdown(
            label: 'Condition genotype',
            value: fatherCondition,
            options: const ['NN', 'Nn', 'nn'],
            onChanged: (v) => setState(() => fatherCondition = v),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: fatherHistory,
            decoration: const InputDecoration(
              labelText: 'Fictional medical history',
            ),
          ),
          const SizedBox(height: 12),
          const _FormSection('Mother'),
          TextField(
            controller: mother,
            decoration: const InputDecoration(labelText: 'Mother name'),
          ),
          const SizedBox(height: 8),
          _GenotypeDropdown(
            label: 'Basic genotype',
            value: motherBasic,
            options: const ['BB', 'Bb', 'bb'],
            onChanged: (v) => setState(() => motherBasic = v),
          ),
          const SizedBox(height: 8),
          _GenotypeDropdown(
            label: 'ABO genotype',
            value: motherAbo,
            options: const ['Iᴬ/Iᴬ', 'Iᴬ/i', 'Iᴮ/Iᴮ', 'Iᴮ/i', 'Iᴬ/Iᴮ', 'i/i'],
            onChanged: (v) => setState(() => motherAbo = v),
          ),
          const SizedBox(height: 8),
          _GenotypeDropdown(
            label: 'Condition genotype',
            value: motherCondition,
            options: const ['NN', 'Nn', 'nn'],
            onChanged: (v) => setState(() => motherCondition = v),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: motherHistory,
            decoration: const InputDecoration(
              labelText: 'Fictional medical history',
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () async {
              final picked = await FilePicker.platform.pickFiles(
                type: FileType.image,
              );
              if (picked?.files.single.path != null) {
                setState(() => imagePath = picked!.files.single.path);
              }
            },
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: Text(
              imagePath == null ? 'Upload family image' : 'Image selected',
            ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () {
          if (name.text.trim().isEmpty ||
              father.text.trim().isEmpty ||
              mother.text.trim().isEmpty) {
            return;
          }
          ParentProfile parent(
            String role,
            TextEditingController personName,
            String basic,
            String abo,
            String condition,
            TextEditingController history,
          ) => ParentProfile(
            name: personName.text.trim(),
            role: role,
            basicTrait: basic == 'bb'
                ? 'Modeled recessive trait'
                : 'Modeled dominant trait',
            basicGenotype: basic,
            bloodType: _bloodType(abo),
            aboAlleles: _aboAlleles(abo),
            conditionStatus: _condition(condition),
            conditionGenotype: condition,
            medicalHistory: history.text.trim().isEmpty
                ? 'No listed history'
                : history.text.trim(),
          );
          Navigator.pop(
            context,
            FamilyProfile(
              name: name.text.trim(),
              description: description.text.trim(),
              imageAsset:
                  imagePath ??
                  widget.initial?.imageAsset ??
                  'assets/families/rivera-family.png',
              father: parent(
                'Father',
                father,
                fatherBasic,
                fatherAbo,
                fatherCondition,
                fatherHistory,
              ),
              mother: parent(
                'Mother',
                mother,
                motherBasic,
                motherAbo,
                motherCondition,
                motherHistory,
              ),
            ),
          );
        },
        child: const Text('Save family'),
      ),
    ],
  );
}

class _FormSection extends StatelessWidget {
  const _FormSection(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          color: AppColors.primary,
        ),
      ),
    ),
  );
}

class _GenotypeDropdown extends StatelessWidget {
  const _GenotypeDropdown({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });
  final String label, value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
    initialValue: value,
    decoration: InputDecoration(labelText: label),
    items: options
        .map((item) => DropdownMenuItem(value: item, child: Text(item)))
        .toList(),
    onChanged: (value) => onChanged(value!),
  );
}

class _ManagerPage extends StatelessWidget {
  const _ManagerPage({
    required this.title,
    required this.subtitle,
    required this.onAdd,
    required this.children,
    this.header,
  });
  final String title, subtitle;
  final VoidCallback onAdd;
  final List<Widget> children;
  final Widget? header;
  @override
  Widget build(BuildContext context) => Stack(
    children: [
      ListView(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 88),
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
          ),
          Text(subtitle, style: const TextStyle(color: AppColors.secondary)),
          if (header != null) ...[const SizedBox(height: 12), header!],
          const SizedBox(height: 10),
          if (children.isEmpty)
            const SoftCard(
              child: Center(
                child: Text('No content yet. Tap Add to create one.'),
              ),
            )
          else
            ...children,
        ],
      ),
      Positioned(
        right: 16,
        bottom: 16,
        child: FloatingActionButton.extended(
          heroTag: 'admin-add-$title',
          onPressed: onAdd,
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
      ),
    ],
  );
}

class _ManageCard extends StatelessWidget {
  const _ManageCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onEdit,
    required this.onDelete,
  });
  final String title, subtitle;
  final IconData icon;
  final VoidCallback onEdit, onDelete;
  @override
  Widget build(BuildContext context) => SoftCard(
    child: Row(
      children: [
        CircleAvatar(
          backgroundColor: AppColors.cream,
          foregroundColor: AppColors.primary,
          child: Icon(icon),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Edit',
          onPressed: onEdit,
          icon: const Icon(Icons.edit_outlined),
        ),
        IconButton(
          tooltip: 'Delete',
          onPressed: onDelete,
          color: Colors.red.shade700,
          icon: const Icon(Icons.delete_outline),
        ),
      ],
    ),
  );
}
