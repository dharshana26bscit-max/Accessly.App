import 'package:accessly/core/models/accessibility_category.dart';
import 'package:accessly/core/models/accessibility_report.dart';
import 'package:accessly/features/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AccessibilityCategory defaults contains all 6 core categories', () {
    final labels =
        AccessibilityCategory.defaults.map((category) => category.label).toList();
    expect(labels, contains('Wheelchair Access'));
    expect(labels, contains('Ramps'));
    expect(labels, contains('Footpaths'));
    expect(labels, contains('Elevators'));
    expect(labels, contains('Parking'));
    expect(labels, contains('Public Facilities'));
    expect(labels.length, 6);
  });

  test('AccessibilityReport serialization round-trip', () {
    final sample = AccessibilityReport.sampleReports.first;
    final map = sample.toMap();
    final restored = AccessibilityReport.fromMap(sample.id, map);
    expect(restored.title, sample.title);
    expect(restored.category, sample.category);
    expect(restored.status, sample.status);
  });

  testWidgets('HomeScreen renders key dashboard sections', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );
    expect(find.text('ACCESSLY'), findsOneWidget);
    expect(find.text('Accessibility Categories'), findsOneWidget);
    expect(find.text('Quick Tools'), findsOneWidget);
    expect(find.text('Latest Updates'), findsOneWidget);
  });
}
