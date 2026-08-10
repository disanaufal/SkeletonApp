import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_embed_unity/flutter_embed_unity.dart';

import 'package:flutter_app/app/router/routes.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Game'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          const Positioned.fill(
            child: EmbedUnity(),
          ),
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: () => context.go(Routes.home),
                child: const Text('Back to Home'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}