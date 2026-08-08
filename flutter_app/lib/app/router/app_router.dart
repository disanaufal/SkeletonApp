import 'package:go_router/go_router.dart';

import '../../features/game/presentation/game_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/settings/presentation/settings_page.dart';
import 'routes.dart';

final appRouter = GoRouter(
  initialLocation: Routes.home,
  routes: [
    GoRoute(
      path: Routes.home,
      builder: (_, _) => const HomePage(),
    ),
    GoRoute(
      path: Routes.game,
      builder: (_, _) => const GamePage(),
    ),
    GoRoute(
      path: Routes.settings,
      builder: (_, _) => const SettingsPage(),
    ),
  ],
);