import 'package:flutter/material.dart';
import 'package:mkanak/core/routing/app_router.dart';
import 'package:mkanak/mkanakApp.dart';

void main() {
  runApp(
    // DevicePreview(
    //   enabled: !kReleaseMode,
    //   builder: (context) => MkanakApp(appRouter: AppRouter()),
    // ),
    MkanakApp(appRouter: AppRouter()),
  );
}
