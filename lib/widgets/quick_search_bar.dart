import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/apps_provider.dart';
import '../theme/theme.dart';

/// A single search bar that filters apps in real time.
class QuickSearchBar extends StatefulWidget {
  const QuickSearchBar({super.key});

  @override
  State<QuickSearchBar> createState() => _QuickSearchBarState();
}

class _QuickSearchBarState extends State<QuickSearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      textDirection: TextDirection.rtl,
      decoration: InputDecoration(
        hintText: 'חיפוש אפליקציה…',
        prefixIcon: const Icon(Icons.search, size: 20),
        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.close, size: 18),
                onPressed: () {
                  _controller.clear();
                  context.read<AppsProvider>().setSearch('');
                },
              )
            : null,
      ),
      onChanged: (q) => context.read<AppsProvider>().setSearch(q),
    );
  }
}
