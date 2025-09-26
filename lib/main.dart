import 'package:flutter/material.dart';
import 'package:monitor/Providers/auth_provider.dart';
import 'package:monitor/Providers/home_providers/tracking_provider.dart';
import 'package:monitor/Providers/screenshot_provider.dart';
import 'package:monitor/Providers/window_usage_provider.dart';
import 'package:monitor/features/login/login_screen.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://sxakwkqoqlnnzioassvn.supabase.co', // Project URL from Supabase
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN4YWt3a3FvcWxubnppb2Fzc3ZuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ3MzQyNzgsImV4cCI6MjA3MDMxMDI3OH0.fN1fbXQ_hLhvWMzBZ_tEUA3d0XYGHe6T9KeNqrKWU7s', // Anon public key from Supabase
  );
  final supabase = Supabase.instance.client;
  try {
    final response = await supabase.from('test_table').select();
    debugPrint('✅ Connected to Supabase!');
    debugPrint('Data: $response');
  } catch (e) {
    debugPrint('❌ Connection failed: $e');
  }
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
       ChangeNotifierProvider(create:(_) => ScreenshotProvider()),
       ChangeNotifierProvider(create: (_) => AuthProvider()),
       ChangeNotifierProvider(create: (_) => WindowUsageProvider()),
        ChangeNotifierProvider(create: (_) => TrackingProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const  LoginScreen()
      ),
    );
  }
}