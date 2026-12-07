
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import 'screens/splash_screen.dart';
import 'services/background_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Launch Flutter immediately.
  runApp(const TraceHerApp());

  // Handle Bluetooth permissions and service startup
  // independently of the Flutter application launch.
  _initializeBackgroundService();
}

Future<void> _initializeBackgroundService() async {
  try {
    final scanStatus =
    await Permission.bluetoothScan.request();

    final connectStatus =
    await Permission.bluetoothConnect.request();

    if (scanStatus.isGranted && connectStatus.isGranted) {
      await BackgroundService.start();

      debugPrint('TraceHer: Background initialization completed');
    } else {
      debugPrint(
        'TraceHer: Bluetooth permissions not granted.',
      );
    }
  } catch (e) {
    debugPrint(
      'TraceHer: Background initialization error: $e',
    );
  }
}

class TraceHerApp extends StatelessWidget {
  const TraceHerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TraceHer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
