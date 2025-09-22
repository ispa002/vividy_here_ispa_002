import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_page.dart';
import 'home_page.dart';
import 'cart_page.dart';
import 'logout_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://asatqmsbcmbznfsudaef.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFzYXRxbXNiY21iem5mc3VkYWVmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTg0NjI2NDksImV4cCI6MjA3NDAzODY0OX0.kE5y7e_1hfUJBsd1lWmIezcI3oaO5RHWKCNiI4TwGZg',
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Vividly",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => AuthPage(),
        '/home': (context) => HomePage(),
        '/cart': (context) => CartPage(),
        '/logout': (context) => LogoutPage(),
      },
    );
  }
}
