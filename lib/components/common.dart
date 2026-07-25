import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.arrow_forward,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData icon;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 54,
    child: FilledButton.icon(
      onPressed: onPressed,
      iconAlignment: IconAlignment.end,
      icon: Icon(icon),
      label: Text(
        label,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primary,
        disabledBackgroundColor: AppColors.border,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 52,
    child: OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: AppColors.primary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class ScreenHeader extends StatelessWidget implements PreferredSizeWidget {
  const ScreenHeader({super.key, required this.title, this.showBack = true});
  final String title;
  final bool showBack;
  @override
  Size get preferredSize => const Size.fromHeight(52);
  @override
  Widget build(BuildContext context) => AppBar(
    toolbarHeight: 52,
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    centerTitle: true,
    automaticallyImplyLeading: showBack,
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
  );
}

class SoftCard extends StatelessWidget {
  const SoftCard({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });
  final Widget child;
  final Color color;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => Card(
    elevation: 1,
    shadowColor: AppColors.lightBrown.withValues(alpha: .25),
    color: color,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
      side: const BorderSide(color: AppColors.border),
    ),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(padding: padding, child: child),
    ),
  );
}

class LessonCard extends StatelessWidget {
  const LessonCard({
    super.key,
    required this.lesson,
    required this.index,
    required this.onTap,
    this.locked = false,
    this.status,
  });
  final Lesson lesson;
  final int index;
  final VoidCallback? onTap;
  final bool locked;
  final String? status;
  @override
  Widget build(BuildContext context) => Opacity(
    opacity: locked ? .58 : 1,
    child: SoftCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      child: Row(
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: lesson.progress == 1
                ? AppColors.success
                : AppColors.nude,
            foregroundColor: Colors.white,
            child: Text('${index + 1}'),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  lesson.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${lesson.difficulty}  •  ${lesson.minutes} min  •  ${status ?? ''}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 34,
            child: locked
                ? const Icon(Icons.lock_outline, color: AppColors.secondary)
                : lesson.progress == 1
                ? const Icon(Icons.check_circle, color: AppColors.success)
                : lesson.progress == 0
                ? const Icon(Icons.arrow_forward, color: AppColors.primary)
                : CircularProgressIndicator(
                    value: lesson.progress,
                    backgroundColor: AppColors.cream,
                    color: AppColors.success,
                    strokeWidth: 5,
                  ),
          ),
        ],
      ),
    ),
  );
}

class EducationalDisclaimer extends StatelessWidget {
  const EducationalDisclaimer({
    super.key,
    this.text =
        'Fictional classroom example only. This is not medical advice, diagnosis, genetic counseling, or a personal risk prediction.',
  });
  final String text;
  @override
  Widget build(BuildContext context) => SoftCard(
    color: AppColors.cream,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.shield_outlined, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 12, color: AppColors.secondary),
          ),
        ),
      ],
    ),
  );
}

class GenotypeSelector extends StatelessWidget {
  const GenotypeSelector({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
  });
  final String label;
  final List<String> options;
  final String? value;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => SoftCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options
              .map(
                (e) => ChoiceChip(
                  label: Text(e),
                  selected: value == e,
                  onSelected: (_) => onChanged(e),
                  selectedColor: AppColors.nude,
                ),
              )
              .toList(),
        ),
      ],
    ),
  );
}

class PunnettSquare extends StatelessWidget {
  const PunnettSquare({
    super.key,
    required this.p1,
    required this.p2,
    required this.cells,
  });
  final String p1, p2;
  final List<String> cells;
  Widget box(String text, {bool header = false}) => Container(
    alignment: Alignment.center,
    height: 52,
    decoration: BoxDecoration(
      color: header ? AppColors.sage : Colors.white,
      border: Border.all(color: AppColors.border),
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 17,
        fontWeight: header ? FontWeight.w700 : FontWeight.w800,
      ),
    ),
  );
  @override
  Widget build(BuildContext context) {
    final a = p1.split(''), b = p2.split('');
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: SizedBox()),
            Expanded(child: box(a[0], header: true)),
            Expanded(child: box(a[1], header: true)),
          ],
        ),
        Row(
          children: [
            Expanded(child: box(b[0], header: true)),
            Expanded(child: box(cells[0])),
            Expanded(child: box(cells[2])),
          ],
        ),
        Row(
          children: [
            Expanded(child: box(b[1], header: true)),
            Expanded(child: box(cells[1])),
            Expanded(child: box(cells[3])),
          ],
        ),
      ],
    );
  }
}
