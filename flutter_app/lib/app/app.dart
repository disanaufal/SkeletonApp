import 'package:flutter/material.dart';
import 'package:flutter_app/app/theme/app_theme.dart';

import 'router/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,

      debugShowCheckedModeBanner: false,

      title: 'Skeleton App',

      theme: AppTheme.light,
    );
  }
}