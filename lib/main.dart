import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopapp/screens/add_section.dart';
import 'package:shopapp/screens/login_page.dart';
import 'package:shopapp/screens/profile_section.dart';
import 'package:shopapp/themes/app_theme.dart';
import 'package:shopapp/themes/app_theme_provider.dart';
import 'navigation/navigation_page.dart';

void main() {
  runApp(
    ProviderScope(
      child: DevicePreview(
        enabled: !kReleaseMode, // Disable on release builds
        builder: (context) => const MyApp(),
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(appTheme);

    return MaterialApp(
      useInheritedMediaQuery: true, // <- Required for DevicePreview
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context), // <- Adds locale support
      builder: DevicePreview.appBuilder, // <- Wraps your UI for preview
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode.mode,
      home: const LoginPage(),
    );
  }
}
