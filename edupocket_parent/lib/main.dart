import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'screens/parent_auth_screen.dart';
import 'screens/parent_home_screen.dart';

const Color kAlabaster = Color(0xFFFAF7F2);
const Color kEmerald = Color(0xFF0F3D2E);
const Color kEmeraldLight = Color(0xFF1A5A45);
const Color kGold = Color(0xFFD4AF37);
const Color kInk = Color(0xFF14201C);
const Color kMuted = Color(0xFF5F6C67);
const Color kBorder = Color(0xFFE2DDD3);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const definedUrl = String.fromEnvironment('SUPABASE_URL');
  const definedAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  final supabaseUrl = definedUrl.isNotEmpty
      ? definedUrl
      : 'https://kxrhospwjcplqvopmsxf.supabase.co';
  final supabaseAnonKey = definedAnonKey.isNotEmpty
      ? definedAnonKey
      : 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imt4cmhvc3B3amNwbHF2b3Btc3hmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODgxNTA3NDAsImV4cCI6MjEwMzcyNjc0MH0.VLhfAZGKYVrx1cMgZuZ9Awrg71hW75RjrjM_drmcD0M';

  await Supabase.initialize(
    url: supabaseUrl,
    publishableKey: supabaseAnonKey,
  );

  runApp(const EduPocketParentApp());
}

class EduPocketParentApp extends StatelessWidget {
  const EduPocketParentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduPocket Parents',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kEmerald,
          primary: kEmerald,
          secondary: kGold,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: kAlabaster,
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
      ),
      home: const _ParentAuthGate(),
    );
  }
}

class _ParentAuthGate extends StatelessWidget {
  const _ParentAuthGate();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final session =
            snapshot.data?.session ?? Supabase.instance.client.auth.currentSession;
        if (session != null) {
          return const ParentHomeScreen();
        }
        return const ParentAuthScreen();
      },
    );
  }
}
