import 'package:flutter/material.dart';

import 'router/app_router.dart';

void main() {
  runApp(RouteLabApp());
}

class RouteLabApp extends StatelessWidget {
  RouteLabApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Route Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F2A44)),
        useMaterial3: true,
      ),
      routerConfig: _appRouter.config(),
    );
  }
}
