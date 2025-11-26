import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/favorites_provider.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const AniMobiApp());
}

class AniMobiApp extends StatelessWidget {
  const AniMobiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FavoritesProvider(),
      child: MaterialApp(
        title: 'AniMobi',
        theme: ThemeData(
          primaryColor: const Color(0xFF109B3E),
          appBarTheme: const AppBarTheme(
            color: Color(0xFF109B3E),
            foregroundColor: Colors.white,
            centerTitle: false,
            elevation: 0,
          ),
          scaffoldBackgroundColor: Colors.white,
          useMaterial3: true,
        ),
        home: const MainScreen(),
      ),
    );
  }
}