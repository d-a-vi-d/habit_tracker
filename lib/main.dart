import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '/widgets/app_shell.dart';
import 'utils/themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load();
  final supabaseUrl = dotenv.get('SUPABASE_URL');
  final anonKey = dotenv.get('SUPABASE_ANON_KEY');

  await Supabase.initialize(url: supabaseUrl, publishableKey: anonKey);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker',
      theme: Themes.light,
      darkTheme: Themes.dark,
      themeMode: ThemeMode.system,
      home: const AppShell(),
    );
  }
}

// whatsapp farbpalette
  // Rolle	Light	Dark
  // primary (Header, Buttons)	0xFF008069	0xFF00A884
  // onPrimary	0xFFFFFFFF	0xFF111B21
  // secondary (das typische WhatsApp-Grün)	0xFF25D366	0xFF25D366
  // onSecondary	0xFF111B21	0xFF111B21
  // surface (Hintergrund)	0xFFFFFFFF	0xFF111B21
  // onSurface (Text)	0xFF111B21	0xFFE9EDEF
  // error	0xFFEA0038	0xFFEA0038