import 'package:ai_comp_mobile/main.dart';
import 'package:ai_comp_mobile/screens/offline_study_library_screen.dart';
import 'package:ai_comp_mobile/screens/preparation_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('dashboard makes offline study first and keeps online test action gated', (tester) async {
    await tester.pumpWidget(const AiCompMobileApp(firebaseEnabled: false));

    expect(find.text('AI-COMP Preparation'), findsOneWidget);
    expect(find.text('Prepare smarter.\nLearn with clarity.'), findsOneWidget);
    expect(find.text('Study library'), findsOneWidget);
    expect(find.textContaining('Main chapter'), findsOneWidget);
    expect(find.text('Start studying offline'), findsOneWidget);
    expect(find.textContaining('without internet'), findsOneWidget);
    final primaryStudyButton = tester.widget<FilledButton>(
      find.byKey(const ValueKey('dashboard-primary-study-action')),
    );
    expect(primaryStudyButton.onPressed, isNotNull);

    final dashboardScrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Connect to create test'),
      220,
      scrollable: dashboardScrollable,
    );
    final testButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Connect to create test'),
    );
    expect(testButton.onPressed, isNull);

    await tester.scrollUntilVisible(
      find.text('API base URL'),
      220,
      scrollable: dashboardScrollable,
    );
    expect(find.text('Learner ID'), findsOneWidget);
    expect(find.text('Access token'), findsOneWidget);
    expect(find.text('Connect & load progress'), findsOneWidget);
  });

  testWidgets('dashboard prioritizes study, quiz and previous papers before setup',
      (tester) async {
    tester.view.physicalSize = const Size(390, 3200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const AiCompMobileApp(firebaseEnabled: false));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const ValueKey('dashboard-learning-path-heading')), findsOneWidget);
    final studyTop = tester.getTopLeft(
      find.byKey(const ValueKey('dashboard-study-library-card')),
    ).dy;
    final quizTop = tester.getTopLeft(
      find.byKey(const ValueKey('dashboard-quiz-card')),
    ).dy;
    final previousTop = tester.getTopLeft(
      find.byKey(const ValueKey('previous-exam-papers-card')),
    ).dy;
    final connectionTop = tester.getTopLeft(
      find.byKey(const ValueKey('dashboard-connection-card')),
    ).dy;

    expect(studyTop, lessThan(quizTop));
    expect(quizTop, lessThan(previousTop));
    expect(previousTop, lessThan(connectionTop));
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

  testWidgets('dashboard reflects counts from its loaded study-library data', (tester) async {
    final library = _dashboardStudyLibraryFixture();
    await tester.pumpWidget(
      MaterialApp(
        home: PreparationHomeScreen(
          offlineLibraryDataLoader: () async => library,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(library.subjects.length, 2);
    expect(library.topicGroupCount, 3);
    expect(library.conceptCount, 4);
    expect(library.questions.length, 9);
    expect(find.byKey(const ValueKey('dashboard-offline-library-metrics')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('dashboard-offline-subjects')),
        matching: find.text('2'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('dashboard-offline-topic-groups')),
        matching: find.text('3'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('dashboard-offline-subtopics')),
        matching: find.text('4'),
      ),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('dashboard-offline-review-pending-qa')),
      findsNothing,
    );
    expect(find.text('9'), findsNothing);
    expect(find.textContaining('Review-pending Q&A'), findsNothing);
    expect(find.textContaining('समीक्षा बाकी'), findsNothing);
    expect(find.byKey(const ValueKey('study-library-subject-selector')), findsNothing);

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('previous-exam-papers-card')),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byKey(const ValueKey('previous-exam-papers-card')), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('practice-subject-selector')),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byKey(const ValueKey('practice-subject-selector')), findsOneWidget);
    expect(find.text('Quiz के लिए विषय चुनें'), findsOneWidget);
  });
}

/// Small UI-only fixture proves that dashboard metrics follow loaded data;
/// production always uses OfflineStudyLibraryScreen.loadLibraryData().
OfflineStudyLibraryData _dashboardStudyLibraryFixture() {
  return OfflineStudyLibraryData(
    subjects: [
      {
        'subject_label': 'राजस्थान इतिहास',
        'topic_groups': [
          {
            'topic_name': 'प्राचीन इतिहास',
            'subtopics': [
              {'concept_id': 'fixture-history-a'},
            ],
          },
          {
            'topic_name': 'मध्यकालीन इतिहास',
            'subtopics': [
              {'concept_id': 'fixture-history-b'},
              {'concept_id': 'fixture-history-c'},
            ],
          },
        ],
      },
      {
        'subject_label': 'राजस्थान भूगोल',
        'topic_groups': [
          {
            'topic_name': 'भौतिक भूगोल',
            'subtopics': [
              {'concept_id': 'fixture-geography-a'},
            ],
          },
        ],
      },
    ],
    questions: List.generate(
      9,
      (index) => {'one_liner_id': 'DASHBOARD-TEST-${index + 1}'},
    ),
  );
}

