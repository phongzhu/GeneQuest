import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GeneQuestNavItem {
  const GeneQuestNavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

class AnimatedBottomNavigation extends StatelessWidget {
  const AnimatedBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.items,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final List<GeneQuestNavItem> items;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Container(
      height: 44 + bottomInset,
      color: Colors.white,
      padding: EdgeInsets.only(bottom: bottomInset),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = constraints.maxWidth / items.length;
          final activeCenter = itemWidth * (selectedIndex + .5);
          final homeSelected = items[selectedIndex].label == 'Home';
          final activeSize = homeSelected ? 54.0 : 44.0;
          return TweenAnimationBuilder<double>(
            tween: Tween(end: activeCenter),
            duration: const Duration(milliseconds: 480),
            curve: Curves.easeOutCubic,
            builder: (context, notchCenter, child) => Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _NavBarPainter(
                      notchCenter,
                      emphasized: homeSelected,
                    ),
                  ),
                ),
                Positioned.fill(
                  top: 0,
                  child: Row(
                    children: List.generate(items.length, (index) {
                      final item = items[index];
                      final selected = index == selectedIndex;
                      return Expanded(
                        child: Semantics(
                          button: true,
                          selected: selected,
                          label: item.label,
                          child: InkResponse(
                            key: ValueKey('nav-${item.label}'),
                            onTap: () => onSelected(index),
                            radius: 28,
                            containedInkWell: true,
                            highlightShape: BoxShape.circle,
                            splashColor: AppColors.nude.withValues(alpha: .16),
                            child: Center(
                              child: AnimatedOpacity(
                                opacity: selected ? 0 : 1,
                                duration: const Duration(milliseconds: 180),
                                child: Icon(
                                  item.icon,
                                  color: AppColors.lightBrown,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Positioned(
                  left: notchCenter - (activeSize / 2),
                  top: homeSelected ? -22 : -15,
                  child: Semantics(
                    button: true,
                    selected: true,
                    label: items[selectedIndex].label,
                    child: GestureDetector(
                      onTap: () => onSelected(selectedIndex),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutBack,
                        width: activeSize,
                        height: activeSize,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.background,
                            width: 4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: .3),
                              blurRadius: homeSelected ? 16 : 10,
                              offset: Offset(0, homeSelected ? 7 : 4),
                            ),
                          ],
                        ),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 260),
                          transitionBuilder: (child, animation) =>
                              ScaleTransition(
                                scale: animation,
                                child: FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              ),
                          child: Icon(
                            items[selectedIndex].selectedIcon,
                            key: ValueKey(selectedIndex),
                            color: Colors.white,
                            size: homeSelected ? 27 : 21,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NavBarPainter extends CustomPainter {
  const _NavBarPainter(this.notchCenter, {required this.emphasized});
  final double notchCenter;
  final bool emphasized;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _path(size);
    canvas.drawShadow(path, AppColors.dark.withValues(alpha: .38), 7, false);
    canvas.drawPath(path, Paint()..color = Colors.white);
  }

  Path _path(Size size) {
    final notchRadius = emphasized ? 39.0 : 32.0;
    final notchDepth = emphasized ? 36.0 : 30.0;
    const top = 0.0;
    final path = Path()..moveTo(0, top);
    path.lineTo(notchCenter - notchRadius, top);
    path.cubicTo(
      notchCenter - (emphasized ? 31 : 25),
      top,
      notchCenter - (emphasized ? 34 : 27),
      notchDepth,
      notchCenter,
      notchDepth,
    );
    path.cubicTo(
      notchCenter + (emphasized ? 34 : 27),
      notchDepth,
      notchCenter + (emphasized ? 31 : 25),
      top,
      notchCenter + notchRadius,
      top,
    );
    path.lineTo(size.width, top);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.lineTo(0, top);
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant _NavBarPainter oldDelegate) =>
      oldDelegate.notchCenter != notchCenter ||
      oldDelegate.emphasized != emphasized;
}
