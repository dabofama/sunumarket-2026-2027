import 'package:material_ui/material_ui.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SunuMarket',
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}