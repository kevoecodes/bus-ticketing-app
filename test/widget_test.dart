import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bus_ticketing_app/main.dart';

void main() {
  testWidgets('App smoke test - Login screen loads', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BusTicketApp());

    // Verify that the login screen is displayed
    expect(find.text('BusTicket'), findsOneWidget);
    expect(find.text('Your journey begins here'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    
    // Verify email and password fields exist
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    
    // Verify buttons exist
    expect(find.text('Continue as Guest'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });

  testWidgets('Login form validation test', (WidgetTester tester) async {
    await tester.pumpWidget(const BusTicketApp());

    // Find and tap the Sign In button without filling form
    final signInButton = find.text('Sign In').last;
    await tester.tap(signInButton);
    await tester.pump();

    // Verify validation messages appear
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
  });

  testWidgets('Guest login navigation test', (WidgetTester tester) async {
    await tester.pumpWidget(const BusTicketApp());

    // Find and tap the Continue as Guest button
    final guestButton = find.text('Continue as Guest');
    await tester.tap(guestButton);
    await tester.pumpAndSettle();

    // Verify that we navigated to the main screen
    expect(find.text('BusTicket'), findsOneWidget); // AppBar title
    expect(find.byIcon(Icons.home_outlined), findsOneWidget);
    expect(find.byIcon(Icons.confirmation_number_outlined), findsOneWidget);
  });

  testWidgets('Responsive layout test - SafeArea', (WidgetTester tester) async {
    await tester.pumpWidget(const BusTicketApp());

    // Verify SafeArea widget exists
    expect(find.byType(SafeArea), findsWidgets);
    
    // Verify SingleChildScrollView exists for scrolling
    expect(find.byType(SingleChildScrollView), findsWidgets);
  });

  testWidgets('Text overflow prevention test', (WidgetTester tester) async {
    await tester.pumpWidget(const BusTicketApp());

    // Verify all Text widgets are properly rendered (no overflow)
    // This will fail if there are overflow errors
    await tester.pumpAndSettle();
    
    // If we get here without errors, text overflow is properly handled
    expect(true, isTrue);
  });
}
