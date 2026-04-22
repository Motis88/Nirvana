import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme.dart';
import '../widgets/greeting_header.dart';
import '../widgets/time_date_block.dart';
import '../widgets/essential_apps_list.dart';
import '../widgets/single_widget_slot.dart';
import '../widgets/focus_chip.dart';
import '../widgets/gentle_nudge_card.dart';
import '../providers/apps_provider.dart';
import 'drawer_screen.dart';

/// The main home screen of the Nirvana launcher.
/// Swipe up → full app drawer.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragEnd: (details) {
        // Swipe up opens the drawer
        if (details.primaryVelocity != null && details.primaryVelocity! < -300) {
          Navigator.of(context).push(_drawerRoute());
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: NirvanaSpacing.block,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: NirvanaSpacing.block),
                const GreetingHeader(),
                const SizedBox(height: NirvanaSpacing.unit),
                const TimeDateBlock(),
                const SizedBox(height: NirvanaSpacing.block),
                const FocusChip(),
                const SizedBox(height: NirvanaSpacing.block),
                const Expanded(child: EssentialAppsList()),
                const SingleWidgetSlot(),
                const SizedBox(height: NirvanaSpacing.unit),
                GentleNudgeCard(message: 'היית כאן הרבה זמן. לחזור למה שחשוב?'),
                const SizedBox(height: NirvanaSpacing.block),
                _SwipeHint(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PageRoute<void> _drawerRoute() => PageRouteBuilder(
        pageBuilder: (_, __, ___) => const DrawerScreen(),
        transitionsBuilder: (_, anim, __, child) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 250),
      );
}

class _SwipeHint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Icon(
            Icons.keyboard_arrow_up,
            color: Theme.of(context).textTheme.bodySmall?.color,
            size: 20,
          ),
          Text(
            'כל האפליקציות',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
