import 'package:flutter/material.dart';
import '../components/common.dart';
import '../theme/app_theme.dart';

class SavedResultsScreen extends StatelessWidget {
  const SavedResultsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const ScreenHeader(title: 'Saved Results'),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.bookmark_border,
              size: 64,
              color: AppColors.lightBrown,
            ),
            const SizedBox(height: 16),
            const Text(
              'No saved results yet',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Simulation results are temporary in this prototype and are not permanently stored.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.secondary),
            ),
            const SizedBox(height: 22),
            SecondaryButton(
              label: 'Go Back',
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    ),
  );
}
