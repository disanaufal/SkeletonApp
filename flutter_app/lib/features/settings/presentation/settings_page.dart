import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_app/app/router/routes.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
         centerTitle: true
         ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go(Routes.home),
          child: const Text('Back to Home'),
        ),
      ),
    );
  }
}
