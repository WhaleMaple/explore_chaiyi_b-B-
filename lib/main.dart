import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/main_scaffold.dart';


void main() {
  runApp(const ProviderScope(child: ExploreChiayiApp()));
}

class ExploreChiayiApp extends StatelessWidget {
  const ExploreChiayiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explore Chiayi 探索諸羅',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F7F2),
      ),
      home: const MainScaffold(),
    );
  }
}