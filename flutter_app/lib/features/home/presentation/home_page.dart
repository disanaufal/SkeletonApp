import 'package:flutter/material.dart';
import 'package:flutter_app/core/providers/app_provider.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_app/app/router/routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appName = ref.watch(appNameProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(appName),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => context.go(Routes.game),
              child: const Text('Start Game')),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(Routes.settings),
              child: const Text('Settings')
            )
          ],       
        ),
      ),
    );
  }
}