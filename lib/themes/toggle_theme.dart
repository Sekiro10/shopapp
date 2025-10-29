import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_theme_provider.dart';

class TogglePage extends ConsumerWidget {
  const TogglePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appTheme);
    final isDark = theme.mode == ThemeMode.dark;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, anim) =>
          RotationTransition(turns: child.key == const ValueKey('dark')
              ? Tween<double>(begin: 1, end: 0.75).animate(anim)
              : Tween<double>(begin: 0.75, end: 1).animate(anim),
              child: FadeTransition(opacity: anim, child: child)),
      child: IconButton(
        key: ValueKey(isDark ? 'dark' : 'light'),
        icon: Icon(
          isDark ? Icons.dark_mode : Icons.light_mode,
          color: isDark ? Colors.yellow[600] : Colors.orange,
          size: 28,
        ),
        onPressed: () => ref.read(appTheme).toggleTheme(),
      ),
    );
  }
}
