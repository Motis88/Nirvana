import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/launcher_provider.dart';
import '../widgets/greeting_header.dart';
import '../widgets/time_date_block.dart';
import '../widgets/essential_apps_list.dart';
import '../widgets/focus_chip.dart';
import '../widgets/gentle_nudge_card.dart';
import '../widgets/deep_focus_panel.dart';
import 'app_drawer_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: GestureDetector(
          onVerticalDragEnd: (details) {
            if (details.primaryVelocity != null &&
                details.primaryVelocity! < -300) {
              _openDrawer(context);
            }
          },
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  const GreetingHeader(),
                  const SizedBox(height: 8),
                  const TimeDateBlock(),
                  const SizedBox(height: 40),
                  const GentleNudgeCard(),
                  const DeepFocusPanel(),
                  Expanded(
                    child: const EssentialAppsList(),
                  ),
                  const SizedBox(height: 24),
                  const FocusChip(),
                  const SizedBox(height: 24),
                  _SwipeUpHint(onTap: () => _openDrawer(context)),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openDrawer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AppDrawerScreen(),
    );
  }
}

class _SwipeUpHint extends StatelessWidget {
  final VoidCallback onTap;

  const _SwipeUpHint({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            Icons.keyboard_arrow_up,
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.4),
            size: 20,
          ),
          Text(
            'כל האפליקציות',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.color
                      ?.withOpacity(0.4),
                ),
          ),
        ],
      ),
    );
  }
}
