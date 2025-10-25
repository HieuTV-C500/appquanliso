import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:finance_manager/app/app.dart';

void main() {
  group('Finance Manager App Tests', () {
    testWidgets('App should build without errors', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const FinanceManagerApp());

      // Verify that the app builds successfully
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('App should show bottom navigation', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const FinanceManagerApp());

      // Wait for the app to load
      await tester.pumpAndSettle();

      // Verify that bottom navigation is present
      expect(find.byType(BottomNavigationBar), findsOneWidget);
    });

    testWidgets('App should show home page by default', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const FinanceManagerApp());

      // Wait for the app to load
      await tester.pumpAndSettle();

      // Verify that home page elements are present
      expect(find.text('Finance Manager'), findsOneWidget);
    });

    testWidgets('Bottom navigation should have 5 items', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const FinanceManagerApp());

      // Wait for the app to load
      await tester.pumpAndSettle();

      // Verify that bottom navigation has 5 items
      expect(find.byType(BottomNavigationBar), findsOneWidget);
      final BottomNavigationBar navBar = tester.widget(find.byType(BottomNavigationBar));
      expect(navBar.items.length, 5);
    });
  });
}