import 'package:flutter/material.dart'; // 👈 مهم عشان runApp
import 'package:mkanak/core/di/injection.dart';
import 'package:mkanak/core/routing/app_router.dart';
import 'package:mkanak/mkanakApp.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(
    // 👈 لازم تحط DevicePreview جوه runApp
    MkanakApp(appRouter: AppRouter()),
  );
}
