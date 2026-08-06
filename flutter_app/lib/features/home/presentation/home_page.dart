import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_app/app/router/routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skeleton App'),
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