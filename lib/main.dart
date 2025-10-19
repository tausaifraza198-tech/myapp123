import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/firebase_options.dart';
import 'package:myapp/home_screen.dart';
import 'package:provider/provider.dart';

// VIP branding colors
const royalGold = Color(0xFFDAA520);
const sapphireBlue = Color(0xFF0F52BA);
const elegantBlack = Color(0xFF000000);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'AI King',
          theme: ThemeData(
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(
              seedColor: royalGold,
              brightness: Brightness.light,
              primary: royalGold,
              secondary: sapphireBlue,
            ),
            useMaterial3: true,
            textTheme: GoogleFonts.latoTextTheme(
              Theme.of(context).textTheme.apply(bodyColor: elegantBlack),
            ),
          ),
          darkTheme: ThemeData(
            scaffoldBackgroundColor: elegantBlack,
            colorScheme: ColorScheme.fromSeed(
              seedColor: royalGold,
              brightness: Brightness.dark,
              primary: royalGold,
              secondary: sapphireBlue,
            ),
            useMaterial3: true,
            textTheme: GoogleFonts.latoTextTheme(
              Theme.of(context).textTheme.apply(bodyColor: Colors.white),
            ),
          ),
          themeMode: themeProvider.themeMode,
          home: const HomeScreen(),
        );
      },
    );
  }
}
