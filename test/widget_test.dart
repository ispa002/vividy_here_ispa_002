import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../lib/main.dart';
import '../lib/auth_page.dart';
import '../lib/home_page.dart';

void main() {
  setUpAll(() async {
    
    await Supabase.initialize(
      url: 'https://asatqmsbcmbznfsudaef.supabase.co',
      anonKey: 'eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFzYXRxbXNiY21iem5mc3VkYWVmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTg0NjI2NDksImV4cCI6MjA3NDAzODY0OX0',
    );
  });

  testWidgets('App starts and navigates to either AuthPage or HomePage', (WidgetTester tester) async {
    
    await tester.pumpWidget(MyApp());

    await tester.pumpAndSettle(const Duration(seconds: 30));

    final authPageFinder = find.byType(AuthPage);
    final homePageFinder = find.byType(HomePage);

    expect(
      authPageFinder.evaluate().isNotEmpty || homePageFinder.evaluate().isNotEmpty,
      true,
      reason: 'The app did not navigate to either AuthPage or HomePage after initialization.',
    );
  });
  testWidgets('AuthPage renders necessary components', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    final authPageFinder = find.byType(AuthPage);
    expect(authPageFinder, findsOneWidget);

    expect(find.byKey(const Key('email_input')), findsOneWidget);
    expect(find.byKey(const Key('password_input')), findsOneWidget);
    expect(find.byKey(const Key('sign_in_button')), findsOneWidget);
  });
}
