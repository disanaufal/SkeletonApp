import 'package:flutter/material.dart';
import 'package:flutter_app/core/providers/app_provider.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_app/app/router/routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_app/features/home/providers/home_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appName = ref.watch(appNameProvider);
    final counter = ref.watch(homeCounterProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(appName),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Counter: $counter',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.read(homeCounterProvider.notifier).increment();
              },
              child: const Text('Increment'),
            ),

            const SizedBox(height: 16),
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