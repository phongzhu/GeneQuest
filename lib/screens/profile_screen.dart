import 'package:flutter/material.dart';
import '../components/common.dart';
import '../theme/app_theme.dart';
import 'saved_results_screen.dart';
import 'login_screen.dart';
import 'progress_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const ScreenHeader(title: 'Profile'),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 16),
            const CircleAvatar(
              radius: 46,
              backgroundColor: AppColors.nude,
              child: Text(
                'GL',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppColors.dark,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Gene Learner',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
            ),
            const Text(
              'Fictional student profile',
              style: TextStyle(color: AppColors.secondary),
            ),
            const SizedBox(height: 22),
            SoftCard(
              color: AppColors.dark,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ProfileStat('6', 'Lessons'),
                  _ProfileStat('84%', 'Quiz Avg'),
                  _ProfileStat('3', 'Day Streak'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SoftCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProgressScreen()),
              ),
              child: const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  Icons.insights_outlined,
                  color: AppColors.primary,
                ),
                title: Text(
                  'Learning Progress',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('View your temporary course summary'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
            SoftCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SavedResultsScreen()),
              ),
              child: const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.bookmark_outline, color: AppColors.primary),
                title: Text(
                  'Saved Results',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('Temporary prototype results'),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
            const EducationalDisclaimer(
              text:
                  'GeneQuest is a classroom learning tool. It does not provide medical advice, diagnosis, treatment, pregnancy advice, or genetic counseling.',
            ),
            const SizedBox(height: 16),
            SecondaryButton(
              label: 'Log Out',
              onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    ),
  );
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat(this.value, this.label);
  final String value, label;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 23,
          fontWeight: FontWeight.w900,
        ),
      ),
      Text(label, style: const TextStyle(color: AppColors.nude, fontSize: 12)),
    ],
  );
}
