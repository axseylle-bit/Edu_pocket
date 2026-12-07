import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/constants/app_colors.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: ".env");
  } catch (_) {
    // Le fichier .env n'est pas embarqué dans les builds web publics (utiliser --dart-define).
  }

  const definedUrl = String.fromEnvironment('SUPABASE_URL');
  const definedAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  final supabaseUrl = definedUrl.isNotEmpty
      ? definedUrl
      : (dotenv.isInitialized ? dotenv.maybeGet('SUPABASE_URL') : null) ??
          'https://kxrhospwjcplqvopmsxf.supabase.co';
  final supabaseAnonKey = definedAnonKey.isNotEmpty
      ? definedAnonKey
      : (dotenv.isInitialized ? dotenv.maybeGet('SUPABASE_ANON_KEY') : null) ??
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imt4cmhvc3B3amNwbHF2b3Btc3hmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODgxNTA3NDAsImV4cCI6MjEwMzcyNjc0MH0.VLhfAZGKYVrx1cMgZuZ9Awrg71hW75RjrjM_drmcD0M';

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
  );

  runApp(const EEduAdminApp());
}

class EEduAdminApp extends StatelessWidget {
  const EEduAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'e-eduPocket Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.backgroundLight,
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}
