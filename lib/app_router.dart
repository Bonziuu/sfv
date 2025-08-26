import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/import_screen.dart';
import 'screens/edit_screen.dart';

GoRouter createRouter(WidgetRef ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'import',
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: ImportScreen()),
      ),
      GoRoute(
        path: '/edit',
        name: 'edit',
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: EditScreen()),
      ),
    ],
  );
}
