import 'package:flutter/material.dart';
import 'core/config/app_router.dart';
import 'core/config/app_theme.dart';

class PratoNossoApp extends StatelessWidget {
  const PratoNossoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
