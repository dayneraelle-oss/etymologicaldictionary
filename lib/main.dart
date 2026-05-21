import 'package:flutter/material.dart';
import 'services/library_repository.dart';
import 'screens/home_screen.dart';
import 'theme/ancient_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LibraryRepository.instance.getAllWords();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dictionary: Word of Wonders',
      debugShowCheckedModeBanner: false,
      theme: AncientTheme.theme,
      home: const HomeScreen(),
    );
  }
}
