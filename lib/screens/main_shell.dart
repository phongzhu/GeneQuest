import 'package:flutter/material.dart';
import '../components/animated_bottom_navigation.dart';
import '../components/app_top_header.dart';
import 'dashboard_screen.dart';
import 'lessons_screen.dart';
import 'simulation_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 1});
  final int initialIndex;
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int index = widget.initialIndex;
  @override
  Widget build(BuildContext context) {
    final pages = [
      const LessonsScreen(),
      DashboardScreen(onNavigate: (i) => setState(() => index = i)),
      const SimulationScreen(),
    ];
    return Scaffold(
      body: Column(
        children: [
          AppTopHeader(
            onProfileTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
            onNotificationsTap: () =>
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('You are all caught up for now.'),
                  ),
                ),
          ),
          Expanded(
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: IndexedStack(index: index, children: pages),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AnimatedBottomNavigation(
        selectedIndex: index,
        onSelected: (i) => setState(() => index = i),
        items: const [
          GeneQuestNavItem(
            label: 'Learn',
            icon: Icons.school_outlined,
            selectedIcon: Icons.school_rounded,
          ),
          GeneQuestNavItem(
            label: 'Home',
            icon: Icons.home_outlined,
            selectedIcon: Icons.home_rounded,
          ),
          GeneQuestNavItem(
            label: 'Simulate',
            icon: Icons.science_outlined,
            selectedIcon: Icons.science_rounded,
          ),
        ],
      ),
    );
  }
}
