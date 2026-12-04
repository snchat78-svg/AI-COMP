import 'package:ai_comp_mobile/main.dart';
import 'package:ai_comp_mobile/screens/offline_study_library_screen.dart';
import 'package:ai_comp_mobile/screens/preparation_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('dashboard starts with connection setup and disabled test action', (tester) async {
    await tester.pumpWidget(const AiCompMobileApp(firebaseEnabled: false));

    expect(find.text('AI-COMP Preparation'), findsOneWidget);
    expect(find.text('Prepare smarter.\nLearn with clarity.'), findsOneWidget);
    expect(find.text('Study library'), findsOneWidget);
    expect(find.textContaining('Main chapter'), findsOneWidget);
    expect(find.text('Start studying offline'), findsOneWidget);
    expect(find.textContaining('without internet'), findsOneWidget);
    expect(find.text('Choose a subject to continue'), findsOneWidget);
    final primaryStudyButton = tester.widget<FilledButton>(
      find.byKey(const ValueKey('dashboard-primary-study-action')),
    );
    expect(primaryStudyButton.onPressed, isNotNull);

    final dashboardScrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('API base URL'),
      220,
      scrollable: dashboardScrollable,
    );
    expect(find.text('Learner ID'), findsOneWidget);
    expect(find.text('Access token'), findsOneWidget);
    expect(find.text('Connect & load progress'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Connect to create test'),
      260,
      scrollable: dashboardScrollable,
    );
    final testButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Connect to create test'),
    );
    expect(testButton.onPressed, isNull);
  });

  testWidgets('primary dashboard study action opens the offline library without API setup',
      (tester) async {
    await tester.pumpWidget(const AiCompMobileApp(firebaseEnabled: false));

    final primaryAction = find.byKey(
      const ValueKey('dashboard-primary-study-action'),
    );
    expect(primaryAction, findsOneWidget);
    expect(
      tester.widget<FilledButton>(primaryAction).onPressed,
      isNotNull,
    );

    await tester.tap(primaryAction);
    // The destination reads bundled assets asynchronously. Pump the route
    // transition without requiring every ongoing animation to settle.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('राजस्थान अध्ययन लाइब्रेरी'), findsOneWidget);
  });

  testWidgets('dashboard shows the validated offline study inventory', (tester) async {
    final loadedLibrary = await tester.runAsync(
      OfflineStudyLibraryScreen.loadLibraryData,
    );
    expect(loadedLibrary, isNotNull);
    final library = loadedLibrary!;

    await tester.pumpWidget(
      MaterialApp(
        home: PreparationHomeScreen(
          offlineLibraryDataLoader: () async => library,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(library.subjects.length, 5);
    expect(library.topicGroupCount, 28);
    expect(library.conceptCount, 137);
    expect(library.questions.length, 891);
    expect(find.byKey(const ValueKey('dashboard-offline-library-metrics')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('dashboard-offline-subjects')),
        matching: find.text('5'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('dashboard-offline-topic-groups')),
        matching: find.text('28'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('dashboard-offline-subtopics')),
        matching: find.text('137'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('dashboard-offline-review-pending-qa')),
        matching: find.text('891'),
      ),
      findsOneWidget,
    );
    expect(
      find.textContaining('not verified questions or previous-year papers'),
      findsOneWidget,
    );
  });
}
