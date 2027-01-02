import 'dart:async';
import 'dart:convert';

import 'package:ai_comp_mobile/api/ai_comp_api_client.dart';
import 'package:ai_comp_mobile/models/preparation_models.dart';
import 'package:ai_comp_mobile/screens/question_bank_screen.dart';
import 'package:ai_comp_mobile/data/local_question_bank_drafts.dart';
import 'package:ai_comp_mobile/data/local_previous_paper_candidates.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_comp_mobile/localization/question_bank_labels.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

Future<void> pumpUntilFound(
  WidgetTester tester,
  Finder finder, {
  int maxPumps = 60,
}) async {
  for (var attempt = 0; attempt < maxPumps; attempt++) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
  }
  await tester.pump();
}

Future<void> pumpUntilCount(
  WidgetTester tester,
  Finder finder,
  int expectedCount, {
  int maxPumps = 60,
}) async {
  for (var attempt = 0; attempt < maxPumps; attempt++) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().length >= expectedCount) return;
  }
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  http.Response jsonResponse(Map<String, dynamic> body, [int status = 200]) {
    return http.Response(
      jsonEncode(body),
      status,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  }

  Map<String, dynamic> topicRow(String id, String label) => {
        'concept_id': id,
        'label': label,
        'subject': 'राजस्थान भूगोल',
        'topic': 'नदियाँ एवं अपवाह तंत्र',
        'subtopic': label,
        'verified_one_liner_count': 0,
        'pending_one_liner_count': 0,
      };

  Future<List<LocalPreviousPaperCandidate>> loadAndPrimeCandidateSamples({
    required List<String> assetPaths,
    required List<String> candidateIds,
  }) async {
    final wanted = candidateIds.toSet();
    final found = <String, LocalPreviousPaperCandidate>{};
    for (final assetPath in assetPaths) {
      final decoded = jsonDecode(await rootBundle.loadString(assetPath));
      if (decoded is! Map<String, dynamic> || decoded['items'] is! List) {
        throw FormatException('Invalid candidate fixture asset: $assetPath');
      }
      for (final raw in decoded['items'] as List) {
        if (raw is! Map) continue;
        final item = LocalPreviousPaperCandidate.fromJson(
          Map<String, dynamic>.from(raw),
        );
        if (wanted.contains(item.candidateId)) {
          found[item.candidateId] = item;
        }
      }
    }
    if (found.length != wanted.length) {
      throw StateError('Could not load all requested source candidate fixtures.');
    }
    final samples = candidateIds.map((id) => found[id]!).toList(growable: false);
    LocalPreviousPaperCandidates.primeForTests(samples);
    return samples;
  }

  AiCompApiClient apiFor(MockClient client) => AiCompApiClient(
        baseUrl: 'https://api.example.test',
        learnerId: 'learner-1',
        accessToken: 'test-token',
        httpClient: client,
      );

  TopicOneLinerItem chapterTwoKalibangaDraft() =>
      TopicOneLinerItem.fromJson({
        'one_liner_id': 'ch2_KAL-001',
        'concept_id': 'catalog.rajasthan_history_ancient_history_kalibangan',
        'question_text': 'कालीबंगा राजस्थान के किस जिले में स्थित है?',
        'answer_text': 'हनुमानगढ़ जिले में।',
        'language_code': 'hi',
        'source_url': 'https://example.gov.in/kalibanga.pdf',
        'source_evidence': 'KAL-001 — S4, मुद्रित पृष्ठ 34 — स्वतंत्र स्रोत-समीक्षा लंबित।',
        'verification_status': 'NEEDS_REVIEW',
        'importance_score': 0.8,
      });


  testWidgets('loads bounded topic pages and filters by topic/subtopic', (tester) async {
    final topicOffsets = <int>[];
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics')) {
        final offset = int.parse(request.url.queryParameters['offset']!);
        topicOffsets.add(offset);
        if (offset == 0) {
          return jsonResponse({
            'items': List.generate(
              100,
              (index) => topicRow('topic-$index', 'विषय $index'),
            ),
            'pagination': {
              'limit': 100,
              'offset': 0,
              'returned': 100,
              'has_more': true,
            },
          });
        }
        if (offset == 100) {
          return jsonResponse({
            'items': [topicRow('topic-thar', 'थार मरुस्थल')],
            'pagination': {
              'limit': 100,
              'offset': 100,
              'returned': 1,
              'has_more': false,
            },
          });
        }
      }
      return jsonResponse({'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}}, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: QuestionBankScreen(api: api, subjectId: 'राजस्थान भूगोल', enableContentSync: false),
    ));
    await pumpUntilFound(tester, find.text('विषय 0'));

    expect(topicOffsets, [0, 100]);

    await tester.enterText(find.byType(TextField), 'थार');
    await pumpUntilFound(tester, find.text('थार मरुस्थल'));

    expect(find.text('थार मरुस्थल'), findsOneWidget);
    expect(find.text('विषय 0'), findsNothing);
    expect(find.textContaining('1 / 101 उप-विषय'), findsOneWidget);
    expect(find.text('नदियाँ एवं अपवाह तंत्र'), findsOneWidget);
  });

  testWidgets('keeps one-liner and previous-paper empty states independent', (tester) async {
    final requests = <String>[];
    final mock = MockClient((request) async {
      requests.add(request.url.path);
      if (request.url.path.endsWith('/question-bank/topics')) {
        return jsonResponse({
          'items': [topicRow('topic-luni', 'लूणी नदी')],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 1,
            'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'error': {'code': 'CONTENT_UNAVAILABLE', 'message': 'No content.'},
        }, 503);
      }
      if (request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      return jsonResponse({'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}}, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: QuestionBankScreen(api: api, subjectId: 'राजस्थान भूगोल', enableContentSync: false),
    ));
    await pumpUntilFound(tester, find.text('लूणी नदी'));
    await tester.tap(find.text('लूणी नदी'));
    await pumpUntilFound(tester, find.textContaining('सत्यापित प्रश्न लोड नहीं हो सके'));

    expect(find.textContaining('सत्यापित प्रश्न लोड नहीं हो सके'), findsOneWidget);
    expect(requests.any((path) => path.endsWith('/question-bank/one-liners')), isTrue);
    for (var attempt = 0; attempt < 60 &&
        !requests.any((path) => path.endsWith('/question-bank/previous-papers')); attempt++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(requests.any((path) => path.endsWith('/question-bank/previous-papers')), isTrue);

    await tester.tap(find.text('पिछले वर्षों के प्रश्न'));
    await pumpUntilFound(tester, find.text('अभी इस उप-विषय के पुराने प्रश्न टेक्स्ट में उपलब्ध नहीं हैं'));

    expect(find.text('अभी इस उप-विषय के पुराने प्रश्न टेक्स्ट में उपलब्ध नहीं हैं'), findsOneWidget);
  });

  testWidgets('displays separate verified one-liner and historical lists', (tester) async {
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics')) {
        return jsonResponse({
          'items': [topicRow('topic-luni', 'लूणी नदी')],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 1,
            'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'items': [
            {
              'one_liner_id': 'one-liner-1',
              'concept_id': 'topic-luni',
              'question_text': 'लूणी नदी किस दिशा में बहती है?',
              'answer_text': 'दक्षिण-पश्चिम दिशा में।',
              'language_code': 'hi',
              'source_url': 'https://official.example/source',
              'source_evidence': 'Official source, river section.',
              'verification_status': 'VERIFIED',
              'importance_score': 0.9,
            }
          ],
          'pagination': {'limit': 100, 'offset': 0, 'returned': 1, 'has_more': false},
        });
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      return jsonResponse({'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}}, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        enableContentSync: false,
        topic: QuestionBankTopic(
          conceptId: 'topic-luni',
          label: 'लूणी नदी',
          subject: 'राजस्थान भूगोल',
          topic: 'नदियाँ एवं अपवाह तंत्र',
          subtopic: 'लूणी नदी',
          verifiedOneLinerCount: 1,
        ),
      ),
    ));
    await pumpUntilFound(tester, find.textContaining('लूणी नदी किस दिशा में बहती है?'));

    expect(find.textContaining('लूणी नदी किस दिशा में बहती है?'), findsOneWidget);
    expect(find.text('उत्तर: दक्षिण-पश्चिम दिशा में।'), findsOneWidget);
    expect(find.textContaining('सत्यापित स्रोत-साक्ष्य'), findsOneWidget);

    await tester.tap(find.text('पिछले वर्षों के प्रश्न'));
    await pumpUntilFound(tester, find.text('अभी इस उप-विषय के पुराने प्रश्न टेक्स्ट में उपलब्ध नहीं हैं'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();
    expect(find.text('अभी इस उप-विषय के पुराने प्रश्न टेक्स्ट में उपलब्ध नहीं हैं'), findsOneWidget);
    expect(find.textContaining('लूणी नदी किस दिशा में बहती है?'), findsNothing);
  });
  testWidgets('exam-scoped topic browsing does not drop the selected exam ID', (tester) async {
    late http.Request received;
    final mock = MockClient((request) async {
      received = request;
      return jsonResponse({
        'items': [],
        'pagination': {
          'limit': 100,
          'offset': 0,
          'returned': 0,
          'has_more': false,
        },
      });
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: QuestionBankScreen(
        api: api,
        enableContentSync: false,
        subjectId: 'राजस्थान भूगोल',
        examId: 'RSSB_CET_GRADUATION_2026',
      ),
    ));
    await pumpUntilFound(tester, find.textContaining('RSSB_CET_GRADUATION_2026'));

    expect(
      received.url.queryParameters['exam_id'],
      'RSSB_CET_GRADUATION_2026',
    );
    expect(received.url.queryParameters['subject'], 'राजस्थान भूगोल');
    expect(find.textContaining('RSSB_CET_GRADUATION_2026'), findsOneWidget);
    expect(find.text('अभी कोई विषय सूचीबद्ध नहीं है'), findsOneWidget);
  });


  testWidgets('groups child sites under one book chapter without changing concept IDs',
      (tester) async {
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics')) {
        return jsonResponse({
          'items': [
            {
              'concept_id': 'catalog.rajasthan_history_ancient_history_kalibangan',
              'label': 'कालीबंगा',
              'subject': 'राजस्थान इतिहास',
              'topic': 'राजस्थान के प्राचीन सभ्यता स्थल',
              'subtopic': 'कालीबंगा',
              'verified_one_liner_count': 0,
              'pending_one_liner_count': 0,
            },
            {
              'concept_id': 'catalog.rajasthan_history_ancient_history_ahar_banas_culture',
              'label': 'आहड़-बनास संस्कृति',
              'subject': 'राजस्थान इतिहास',
              'topic': 'राजस्थान के प्राचीन सभ्यता स्थल',
              'subtopic': 'आहड़-बनास संस्कृति',
              'verified_one_liner_count': 0,
              'pending_one_liner_count': 0,
            },
            {
              'concept_id': 'catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura_culture',
              'label': 'गणेश्वर-जोधपुरा संस्कृति',
              'subject': 'राजस्थान इतिहास',
              'topic': 'राजस्थान के प्राचीन सभ्यता स्थल',
              'subtopic': 'गणेश्वर-जोधपुरा संस्कृति',
              'verified_one_liner_count': 0,
              'pending_one_liner_count': 0,
            },
            {
              'concept_id': 'catalog.rajasthan_history_ancient_history_bairat',
              'label': 'बैराठ / विराटनगर',
              'subject': 'राजस्थान इतिहास',
              'topic': 'राजस्थान के प्राचीन सभ्यता स्थल',
              'subtopic': 'बैराठ / विराटनगर',
              'verified_one_liner_count': 0,
              'pending_one_liner_count': 0,
            },
            {
              'concept_id': 'catalog.rajasthan_history_ancient_history_matsya_janapada',
              'label': 'मत्स्य जनपद',
              'subject': 'राजस्थान इतिहास',
              'topic': 'राजस्थान के प्राचीन सभ्यता स्थल',
              'subtopic': 'मत्स्य जनपद',
              'verified_one_liner_count': 0,
              'pending_one_liner_count': 0,
            },
          ],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 5,
            'has_more': false,
          },
        });
      }
      return jsonResponse({'items': [], 'pagination': {
        'limit': 100,
        'offset': 0,
        'returned': 0,
        'total_count': 0,
        'has_more': false,
      }});
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: QuestionBankScreen(api: api, subjectId: 'राजस्थान इतिहास', enableContentSync: false),
    ));
    await pumpUntilFound(tester, find.text('राजस्थान के प्राचीन सभ्यता स्थल'));

    expect(find.text('राजस्थान के प्राचीन सभ्यता स्थल'), findsOneWidget);
    expect(find.text('5 उप-विषय'), findsOneWidget);
    expect(find.textContaining('समीक्षा बाकी'), findsNothing);
    expect(find.text('कालीबंगा'), findsOneWidget);
    expect(find.text('आहड़-बनास संस्कृति'), findsOneWidget);
    expect(find.text('गणेश्वर-जोधपुरा संस्कृति'), findsOneWidget);
    expect(find.text('बैराठ / विराटनगर'), findsOneWidget);
    expect(find.text('मत्स्य जनपद'), findsOneWidget);
  });

  testWidgets('question bank navigation uses Hindi labels', (tester) async {
    final mock = MockClient((request) async => jsonResponse({
      'items': [topicRow('topic-hindi', 'लूणी नदी')],
      'pagination': {
        'limit': 100, 'offset': 0, 'returned': 1, 'has_more': false,
      },
    }));
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);
  
    await tester.pumpWidget(MaterialApp(
      home: QuestionBankScreen(api: api, subjectId: 'राजस्थान भूगोल', enableContentSync: false),
    ));
    await pumpUntilFound(tester, find.text('राजस्थान भूगोल — विषय'));
  
    expect(find.text('राजस्थान भूगोल — विषय'), findsOneWidget);
    expect(find.text('विषय और उप-विषय खोजें'), findsOneWidget);
    expect(find.text('लूणी नदी'), findsOneWidget);
  });

  test('translates legacy English catalogue values for display', () {
    expect(questionBankHindiLabel('Rajasthan History'), 'राजस्थान इतिहास');
    expect(questionBankHindiLabel('Rivers and Drainage'), 'नदियाँ एवं अपवाह तंत्र');
    expect(questionBankHindiLabel('Luni River'), 'लूणी नदी');
    expect(questionBankHindiLabel('मत्स्य जनपद'), 'मत्स्य जनपद');
  });

  testWidgets('search finds a Hindi alias from an English API catalogue', (tester) async {
    String? requestedSubject;
    final mock = MockClient((request) async {
      requestedSubject = request.url.queryParameters['subject'];
      return jsonResponse({
        'items': [
          {
            'concept_id': 'catalog.rajasthan_geography_luni_river',
            'label': 'Luni River',
            'subject': 'Rajasthan Geography',
            'topic': 'Rivers and Drainage',
            'subtopic': 'Luni River',
            'verified_one_liner_count': 0,
          },
        ],
        'pagination': {
          'limit': 100, 'offset': 0, 'returned': 1, 'has_more': false,
        },
      });
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: QuestionBankScreen(api: api, subjectId: 'Rajasthan Geography', enableContentSync: false),
    ));
    await pumpUntilFound(tester, find.text('राजस्थान भूगोल — विषय'));

    expect(find.text('राजस्थान भूगोल — विषय'), findsOneWidget);
    expect(find.text('नदियाँ एवं अपवाह तंत्र'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'लूणी नदी');
    await pumpUntilCount(tester, find.text('लूणी नदी'), 2);
    expect(find.text('लूणी नदी'), findsNWidgets(2));
    expect(requestedSubject, 'Rajasthan Geography');
  });


  testWidgets('opens bundled one-liner topics when the online topic service is unavailable', (tester) async {
    LocalQuestionBankDrafts.resetForTests();
    addTearDown(LocalQuestionBankDrafts.resetForTests);
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics')) {
        return jsonResponse(
          {'error': {'code': 'TOPICS_UNAVAILABLE', 'message': 'Offline'}},
          503,
        );
      }
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0, 'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse(
          {'error': {'code': 'PENDING_UNAVAILABLE', 'message': 'Offline'}},
          503,
        );
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0,
            'total_count': 0, 'has_more': false,
          },
        });
      }
      return jsonResponse(
        {'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}},
        500,
      );
    });
    addTearDown(mock.close);
    final api = apiFor(mock);

    await tester.pumpWidget(MaterialApp(
      home: QuestionBankScreen(
        api: api,
        subjectId: 'राजस्थान इतिहास',
        enableContentSync: false,
      ),
    ));
    await tester.enterText(find.byType(TextField), 'कालीबंगा');
    final mainTopic = find.text('राजस्थान के प्राचीन सभ्यता स्थल');
    await pumpUntilFound(tester, mainTopic);
    expect(mainTopic, findsOneWidget);

    final subtopic = find.text('कालीबंगा').last;
    await pumpUntilFound(tester, subtopic);
    await tester.tap(subtopic);
    await pumpUntilFound(
      tester,
      find.text('कालीबंगा राजस्थान के किस जिले में स्थित है?'),
    );

    expect(find.text('अध्ययन नोट्स'), findsWidgets);
    expect(find.text('उत्तर: हनुमानगढ़ जिले में।'), findsOneWidget);
    expect(find.textContaining('समीक्षा लंबित'), findsWidgets);
    expect(find.text('सत्यापित प्रश्न'), findsNothing);
  });

  testWidgets('shows Chapter 2 study notes without publishing review status', (tester) async {
    final requests = <String>[];
    final mock = MockClient((request) async {
      requests.add(request.url.path);
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0, 'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/pending-one-liners')) {
        expect(request.url.queryParameters['concept_id'], 'catalog.rajasthan_history_ancient_history_kalibangan');
        expect(request.url.queryParameters['language_code'], 'hi');
        return jsonResponse({
          'items': [
            {
              'one_liner_id': 'ch2_KAL-001',
              'concept_id': 'catalog.rajasthan_history_ancient_history_kalibangan',
              'question_text': 'कालीबंगा राजस्थान के किस जिले में स्थित है?',
              'answer_text': 'हनुमानगढ़ जिले में।',
              'language_code': 'hi',
              'source_url': 'https://example.gov.in/kalibanga.pdf',
              'source_evidence': 'KAL-001 — S4, मुद्रित पृष्ठ 34 — स्वतंत्र स्रोत-समीक्षा लंबित।',
              'verification_status': 'NEEDS_REVIEW',
              'importance_score': 0.8,
            },
          ],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 1, 'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0,
            'total_count': 0, 'has_more': false,
          },
        });
      }
      return jsonResponse({'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}}, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    LocalQuestionBankDrafts.primeForTests([chapterTwoKalibangaDraft()]);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        enableContentSync: false,
        topic: const QuestionBankTopic(
          conceptId: 'catalog.rajasthan_history_ancient_history_kalibangan',
          label: 'कालीबंगा',
          subject: 'राजस्थान इतिहास',
          topic: 'राजस्थान के प्राचीन सभ्यता स्थल',
          subtopic: 'कालीबंगा',
          verifiedOneLinerCount: 0,
          pendingOneLinerCount: 311,
        ),
      ),
    ));
    await pumpUntilFound(tester, find.textContaining('अध्ययन नोट्स'));

    expect(find.text('अध्ययन नोट्स'), findsWidgets);
    expect(find.textContaining('कालीबंगा राजस्थान के किस जिले में स्थित है?'), findsOneWidget);
    expect(find.text('उत्तर: हनुमानगढ़ जिले में।'), findsOneWidget);
    expect(find.textContaining('स्रोत-संदर्भ'), findsOneWidget);
    expect(find.text('सत्यापित प्रश्न'), findsNothing);
    expect(find.textContaining('समीक्षा बाकी'), findsNothing);
    expect(requests, contains('/api/v1/learners/learner-1/question-bank/pending-one-liners'));
  });

  testWidgets('shows bundled Chapter 2 study notes when the server API is unavailable', (tester) async {
    final requests = <String>[];
    final mock = MockClient((request) async {
      requests.add(request.url.path);
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0, 'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'error': {'code': 'QUESTION_BANK_PENDING_ONE_LINERS_UNAVAILABLE', 'message': 'Database import pending.'},
        }, 503);
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0,
            'total_count': 0, 'has_more': false,
          },
        });
      }
      return jsonResponse({'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}}, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    LocalQuestionBankDrafts.primeForTests([chapterTwoKalibangaDraft()]);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        enableContentSync: false,
        topic: const QuestionBankTopic(
          conceptId: 'catalog.rajasthan_history_ancient_history_kalibangan',
          label: 'कालीबंगा',
          subject: 'राजस्थान इतिहास',
          topic: 'राजस्थान के प्राचीन सभ्यता स्थल',
          subtopic: 'कालीबंगा',
          verifiedOneLinerCount: 0,
          pendingOneLinerCount: 0,
        ),
      ),
    ));
    await pumpUntilFound(tester, find.textContaining('कालीबंगा राजस्थान के किस जिले में स्थित है?'));

    expect(find.text('अध्ययन नोट्स'), findsWidgets);
    expect(find.textContaining('कालीबंगा राजस्थान के किस जिले में स्थित है?'), findsOneWidget);
    expect(find.text('उत्तर: हनुमानगढ़ जिले में।'), findsOneWidget);
    expect(find.textContaining('KAL-001'), findsOneWidget);
    expect(find.textContaining('इन्हें स्वतंत्र रूप से सत्यापित परीक्षा-प्रश्न'), findsOneWidget);
    expect(find.text('सत्यापित प्रश्न'), findsNothing);
    expect(find.textContaining('समीक्षा बाकी'), findsNothing);
    expect(requests, contains('/api/v1/learners/learner-1/question-bank/pending-one-liners'));
  });





  testWidgets('shows parallel-subject bundled drafts as study notes when server data is unavailable', (tester) async {
    LocalQuestionBankDrafts.primeForTests([
      TopicOneLinerItem.fromJson({
        'one_liner_id': 'RAC-DRESS-001',
        'concept_id': 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_traditional_dress_and_ornaments',
        'question_text': 'राजस्थान की पारंपरिक वेशभूषा को मुख्य रूप से कौन-से कारक प्रभावित करते हैं?',
        'answer_text': 'जलवायु, उपलब्ध संसाधन और स्थानीय संस्कृति।',
        'language_code': 'hi',
        'source_url': 'https://rajeduboard.rajasthan.gov.in/books-2019/books-2022/cls10/HistorynCulture.pdf#page=69',
        'source_evidence': 'RAC-DRESS-001 — मुद्रित पृ. 59 — independent review pending.',
        'verification_status': 'NEEDS_REVIEW',
        'importance_score': 0.92,
      }),
    ]);
    addTearDown(LocalQuestionBankDrafts.resetForTests);
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0, 'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'error': {'code': 'QUESTION_BANK_PENDING_ONE_LINERS_UNAVAILABLE', 'message': 'Database import pending.'},
        }, 503);
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0,
            'total_count': 0, 'has_more': false,
          },
        });
      }
      return jsonResponse({'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}}, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        enableContentSync: false,
        topic: const QuestionBankTopic(
          conceptId: 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_traditional_dress_and_ornaments',
          label: 'पारंपरिक वेशभूषा एवं आभूषण',
          subject: 'राजस्थान कला एवं संस्कृति',
          topic: 'भाषा, जनजातियाँ एवं परंपराएँ',
          subtopic: 'पारंपरिक वेशभूषा एवं आभूषण',
          verifiedOneLinerCount: 0,
          pendingOneLinerCount: 0,
        ),
      ),
    ));
    await pumpUntilFound(
      tester,
      find.textContaining('राजस्थान की पारंपरिक वेशभूषा को मुख्य रूप से कौन-से कारक प्रभावित करते हैं?'),
    );

    expect(
      find.textContaining('राजस्थान की पारंपरिक वेशभूषा को मुख्य रूप से कौन-से कारक प्रभावित करते हैं?'),
      findsOneWidget,
    );
    expect(find.text('अध्ययन नोट्स'), findsWidgets);
    expect(
      find.textContaining('राजस्थान की पारंपरिक वेशभूषा को मुख्य रूप से कौन-से कारक प्रभावित करते हैं?'),
      findsOneWidget,
    );
    expect(find.text('उत्तर: जलवायु, उपलब्ध संसाधन और स्थानीय संस्कृति।'), findsOneWidget);
    expect(find.textContaining('RAC-DRESS-001'), findsOneWidget);
    expect(find.text('सत्यापित प्रश्न'), findsNothing);
  });

  testWidgets('does not show an empty state while pending questions are still loading', (tester) async {
    final pendingResponse = Completer<http.Response>();
    var pendingRequestStarted = false;
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0, 'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/pending-one-liners')) {
        pendingRequestStarted = true;
        return pendingResponse.future;
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0,
            'total_count': 0, 'has_more': false,
          },
        });
      }
      return jsonResponse({
        'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'},
      }, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);
    LocalQuestionBankDrafts.primeForTests(const []);
    addTearDown(LocalQuestionBankDrafts.resetForTests);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        enableContentSync: false,
        topic: const QuestionBankTopic(
          conceptId: 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_saints_and_sects',
          label: 'संत एवं संप्रदाय',
          subject: 'राजस्थान कला एवं संस्कृति',
          topic: 'भाषा, जनजातियाँ एवं परंपराएँ',
          subtopic: 'संत एवं संप्रदाय',
          verifiedOneLinerCount: 0,
          pendingOneLinerCount: 0,
        ),
      ),
    ));

    for (var attempt = 0; attempt < 10 && !pendingRequestStarted; attempt++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(pendingRequestStarted, isTrue);
    await tester.pump();
    expect(find.text('अभी कोई एक-पंक्ति प्रश्न उपलब्ध नहीं है'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    pendingResponse.complete(jsonResponse({
      'error': {
        'code': 'QUESTION_BANK_PENDING_ONE_LINERS_UNAVAILABLE',
        'message': 'Database import pending.',
      },
    }, 503));
    await pumpUntilFound(tester, find.text('अध्ययन नोट्स लोड नहीं हो सके'));

    expect(find.text('अभी कोई एक-पंक्ति प्रश्न उपलब्ध नहीं है'), findsNothing);
    expect(find.text('अध्ययन नोट्स लोड नहीं हो सके'), findsOneWidget);
  });

  testWidgets('renders server review-pending questions in the separate study-notes lane', (tester) async {
    final requests = <http.Request>[];
    final mock = MockClient((request) async {
      requests.add(request);
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0, 'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'items': [
            {
              'one_liner_id': 'TEST-SAINTS-001',
              'concept_id': 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_saints_and_sects',
              'question_text': 'परीक्षण हेतु संत-परंपरा का प्रश्न किस स्थिति में दिखाया जाता है?',
              'answer_text': 'केवल अलग समीक्षा-लंबित अध्ययन नोट के रूप में।',
              'language_code': 'hi',
              'source_url': 'https://example.gov.in/review-pending-note',
              'source_evidence': 'Widget-test fixture only; not a factual Rajasthan claim.',
              'verification_status': 'NEEDS_REVIEW',
              'importance_score': 0.5,
            },
          ],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 1, 'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0,
            'total_count': 0, 'has_more': false,
          },
        });
      }
      return jsonResponse({
        'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'},
      }, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);
    LocalQuestionBankDrafts.primeForTests(const []);
    addTearDown(LocalQuestionBankDrafts.resetForTests);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        enableContentSync: false,
        topic: const QuestionBankTopic(
          conceptId: 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_saints_and_sects',
          label: 'संत एवं संप्रदाय',
          subject: 'राजस्थान कला एवं संस्कृति',
          topic: 'भाषा, जनजातियाँ एवं परंपराएँ',
          subtopic: 'संत एवं संप्रदाय',
          verifiedOneLinerCount: 0,
          pendingOneLinerCount: 0,
        ),
      ),
    ));

    await pumpUntilFound(
      tester,
      find.textContaining('परीक्षण हेतु संत-परंपरा का प्रश्न'),
    );

    expect(find.text('अध्ययन नोट्स'), findsWidgets);
    expect(
      find.text('प्रश्न 1. परीक्षण हेतु संत-परंपरा का प्रश्न किस स्थिति में दिखाया जाता है?'),
      findsOneWidget,
    );
    expect(find.text('उत्तर: केवल अलग समीक्षा-लंबित अध्ययन नोट के रूप में।'), findsOneWidget);
    expect(find.textContaining('Widget-test fixture only; not a factual Rajasthan claim.'), findsOneWidget);
    expect(find.text('सत्यापित प्रश्न'), findsNothing);
    expect(
      requests.any((request) =>
          request.url.path.endsWith('/question-bank/pending-one-liners') &&
          request.url.queryParameters['language_code'] == 'hi'),
      isTrue,
    );
  });

  testWidgets('Previous Exam entry opens the historic questions tab first', (tester) async {
    final requests = <String>[];
    final mock = MockClient((request) async {
      requests.add(request.url.path);
      if (request.url.path.endsWith('/question-bank/one-liners') ||
          request.url.path.endsWith('/question-bank/pending-one-liners') ||
          request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      return jsonResponse(
        {'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}},
        500,
      );
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        enableContentSync: false,
        initialTabIndex: 1,
        topic: const QuestionBankTopic(
          conceptId: 'topic-luni',
          label: 'लूणी नदी',
          subject: 'राजस्थान भूगोल',
          topic: 'नदियाँ एवं अपवाह तंत्र',
          subtopic: 'लूणी नदी',
          verifiedOneLinerCount: 0,
        ),
      ),
    ));
    await pumpUntilFound(
      tester,
      find.text('अभी इस उप-विषय के पुराने प्रश्न टेक्स्ट में उपलब्ध नहीं हैं'),
    );

    expect(find.text('पिछले वर्षों के प्रश्न'), findsOneWidget);
    expect(find.text('एक-पंक्ति प्रश्नोत्तर'), findsOneWidget);
    expect(
      requests,
      contains('/api/v1/learners/learner-1/question-bank/previous-papers'),
    );
    expect(find.textContaining('प्रश्नपत्र PDF'), findsNothing);
  });



  testWidgets('Previous Exam opens its own subject list independent of Quiz selection',
      (tester) async {
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics')) {
        return jsonResponse({
          'items': [topicRow('topic-history', 'प्राचीन इतिहास')],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 1,
            'has_more': false,
          },
        });
      }
      return jsonResponse({
        'items': [],
        'pagination': {
          'limit': 100,
          'offset': 0,
          'returned': 0,
          'total_count': 0,
          'has_more': false,
        },
      });
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: PreviousExamSubjectsScreen(
        api: api,
        subjects: const [
          QuestionBankSubject(
            subjectId: 'Rajasthan History',
            subjectLabel: 'Rajasthan History',
            conceptCount: 34,
          ),
          QuestionBankSubject(
            subjectId: 'Rajasthan Geography',
            subjectLabel: 'Rajasthan Geography',
            conceptCount: 32,
          ),
        ],
      ),
    ));
    await pumpUntilFound(tester, find.text('राजस्थान इतिहास'));

    expect(find.text('Previous Exam Papers'), findsOneWidget);
    expect(find.text('राजस्थान इतिहास'), findsOneWidget);
    expect(find.text('राजस्थान भूगोल'), findsOneWidget);

    await tester.tap(find.text('राजस्थान इतिहास'));
    await pumpUntilFound(tester, find.text('Previous Exam — राजस्थान इतिहास'));
    await pumpUntilFound(tester, find.text('प्राचीन इतिहास'));

    expect(find.text('Previous Exam — राजस्थान इतिहास'), findsOneWidget);
  });


  testWidgets('Previous Exam shows flagged source candidates with their Hindi answer and explanation',
      (tester) async {
    LocalPreviousPaperCandidates.primeForTests([
      const LocalPreviousPaperCandidate(
        candidateId: 'TEST-RPSC-PATWAR-2015-Q12',
        conceptId: 'topic-luni',
        subject: 'राजस्थान भूगोल',
        topic: 'नदियाँ एवं अपवाह तंत्र',
        subtopic: 'लूणी नदी',
        questionNumber: 12,
        questionTextHindi: 'लूणी नदी का उद्गम स्थल कौन-सा है?',
        optionsHindi: [
          LocalPreviousPaperOption(key: '1', text: 'नाग पहाड़'),
          LocalPreviousPaperOption(key: '2', text: 'अरावली पर्वतमाला'),
          LocalPreviousPaperOption(key: '3', text: 'विंध्याचल'),
          LocalPreviousPaperOption(key: '4', text: 'मालवा का पठार'),
        ],
        modelKeyOptionNumber: 2,
        answerInHindi: 'विकल्प 2 — अरावली पर्वतमाला।',
        explanationHindi: 'लूणी नदी का उद्गम नाग पहाड़ के निकट अरावली क्षेत्र में माना जाता है।',
        examName: 'पटवार भर्ती परीक्षा 2015',
        examYear: 2015,
        examDate: '2015',
        paperName: 'पटवार लिखित परीक्षा',
        pdfPage: 3,
        sourceLabel: 'पटवार भर्ती परीक्षा 2015 — प्रश्न 12',
        sourceReference: 'पटवार भर्ती परीक्षा 2015 — प्रश्न 12, PDF पृष्ठ 3',
        sourcePdfUrl: 'https://github.com/snchat78-svg/AI-COMP/blob/main/paper.pdf#page=3',
        answerKeyLabel: 'आधिकारिक मॉडल उत्तर-कुंजी',
        answerKeyStatus: 'MODEL_KEY_ONLY_FINAL_KEY_NOT_LOCATED',
        answerReviewFlag: 'INDEPENDENT_REVIEW_REQUIRED',
        reviewStatus: 'NEEDS_REVIEW',
        previousYearPaperLane: 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
        liveDatabaseWrite: false,
      ),
    ]);
    addTearDown(LocalPreviousPaperCandidates.resetForTests);

    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      if (request.url.path.endsWith('/question-bank/one-liners') ||
          request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      return jsonResponse(
        {'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}},
        500,
      );
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        topic: QuestionBankTopic.fromJson(topicRow('topic-luni', 'लूणी नदी')),
        enableContentSync: false,
        initialTabIndex: 1,
      ),
    ));

    await pumpUntilFound(tester, find.text('लूणी नदी का उद्गम स्थल कौन-सा है?'));
    expect(find.textContaining('समीक्षा लंबित'), findsWidgets);
    expect(find.textContaining('पटवार भर्ती परीक्षा 2015'), findsWidgets);
    expect(find.textContaining('विकल्प 2 — अरावली पर्वतमाला।'), findsOneWidget);
    expect(find.textContaining('समीक्षा टिप्पणी: INDEPENDENT_REVIEW_REQUIRED'), findsOneWidget);
    expect(find.textContaining('उत्तर: विकल्प 2 — अरावली पर्वतमाला।'), findsOneWidget);
    expect(
      find.textContaining('व्याख्या: लूणी नदी का उद्गम नाग पहाड़ के निकट अरावली क्षेत्र में माना जाता है।'),
      findsOneWidget,
    );
    expect(find.textContaining('सत्यापित उत्तर:'), findsNothing);
  });

  testWidgets('empty Previous Exam topic shows text-only status and no PDF links',
      (tester) async {
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/one-liners') ||
          request.url.path.endsWith('/question-bank/pending-one-liners') ||
          request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      return jsonResponse(
        {'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}},
        500,
      );
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        topic: QuestionBankTopic.fromJson(topicRow('topic-luni', 'लूणी नदी')),
        enableContentSync: false,
        initialTabIndex: 1,
      ),
    ));

    await pumpUntilFound(
      tester,
      find.text('अभी इस उप-विषय के पुराने प्रश्न टेक्स्ट में उपलब्ध नहीं हैं'),
    );

    expect(find.text('अभी इस उप-विषय के पुराने प्रश्न टेक्स्ट में उपलब्ध नहीं हैं'), findsOneWidget);
    expect(find.textContaining('Master Paper'), findsNothing);
    expect(find.textContaining('प्रश्नपत्र PDF'), findsNothing);
    expect(find.textContaining('सत्यापित उत्तर:'), findsNothing);
    expect(
      find.textContaining('ऐप में पूरे पेपर के सीधे लिंक विकल्प के रूप में नहीं दिखाए जाते'),
      findsOneWidget,
    );
  });

  testWidgets('keeps verified-question and study-note failures clearly separated', (tester) async {
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/one-liners')) {
        return jsonResponse({
          'error': {'code': 'VERIFIED_QUESTION_DOWN', 'message': 'Verified endpoint unavailable.'},
        }, 503);
      }
      if (request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'error': {'code': 'PENDING_QUESTION_DOWN', 'message': 'Pending endpoint unavailable.'},
        }, 503);
      }
      if (request.url.path.endsWith('/question-bank/previous-papers')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      return jsonResponse({
        'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'},
      }, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);
    LocalQuestionBankDrafts.primeForTests(const []);
    addTearDown(LocalQuestionBankDrafts.resetForTests);

    await tester.pumpWidget(MaterialApp(
      home: TopicQuestionBankDetailScreen(
        api: api,
        enableContentSync: false,
        topic: const QuestionBankTopic(
          conceptId: 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_saints_and_sects',
          label: 'संत एवं संप्रदाय',
          subject: 'राजस्थान कला एवं संस्कृति',
          topic: 'भाषा, जनजातियाँ एवं परंपराएँ',
          subtopic: 'संत एवं संप्रदाय',
          verifiedOneLinerCount: 0,
          pendingOneLinerCount: 0,
        ),
      ),
    ));

    await pumpUntilFound(
      tester,
      find.text('प्रश्न और अध्ययन नोट्स लोड नहीं हो सके'),
    );

    expect(find.text('प्रश्न और अध्ययन नोट्स लोड नहीं हो सके'), findsOneWidget);
    expect(find.textContaining('सत्यापित प्रश्न सेवा: कनेक्शन जाँचकर पुनः प्रयास करें।'), findsOneWidget);
    expect(find.textContaining('अध्ययन नोट्स सेवा: सर्वर और स्थानीय प्रश्न-सूची दोनों लोड नहीं हो सके'), findsOneWidget);
    expect(find.text('सत्यापित प्रश्न लोड नहीं हो सके'), findsNothing);
    expect(find.text('अध्ययन नोट्स लोड नहीं हो सके'), findsNothing);
    expect(find.text('पुनः प्रयास करें'), findsOneWidget);
  });



  testWidgets(
      'SR-11 to SR-15 real candidates open under their mapped topic and subtopic',
      (tester) async {
    LocalPreviousPaperCandidates.resetForTests();
    addTearDown(LocalPreviousPaperCandidates.resetForTests);

    final samples = await loadAndPrimeCandidateSamples(
      assetPaths: const [
        'assets/question_bank/gk_20_dec_2026_sr11_q1_40_candidates.json',
        'assets/question_bank/gk_20_dec_2026_sr12_q1_40_candidates.json',
        'assets/question_bank/gk_20_dec_2026_sr13_q1_100_candidates.json',
        'assets/question_bank/gk_20_dec_2026_sr14_q1_100_candidates.json',
        'assets/question_bank/gk_20_dec_2026_sr15_q1_40_candidates.json',
      ],
      candidateIds: const [
        'GK20DEC26-SR-11-Q001',
        'GK20DEC26-SR-12-Q001',
        'GK20DEC26-SR-13-Q014',
        'GK20DEC26-SR-14-Q004',
        'GK20DEC26-SR-15-Q001',
      ],
    );

    expect(samples.map((item) => item.conceptId).every((id) => id.isNotEmpty), isTrue);
    expect(samples.map((item) => item.topic).every((topic) => topic.isNotEmpty), isTrue);
    expect(samples.map((item) => item.subtopic).every((subtopic) => subtopic.isNotEmpty), isTrue);

    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics') ||
          request.url.path.endsWith('/question-bank/previous-papers') ||
          request.url.path.endsWith('/question-bank/one-liners') ||
          request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      return jsonResponse(
        {'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}},
        500,
      );
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    for (final sample in samples) {
      await tester.pumpWidget(MaterialApp(
        home: QuestionBankScreen(
          api: api,
          subjectId: sample.subject,
          enableContentSync: false,
          previousPapersOnly: true,
        ),
      ));

      // Filter to the candidate's mapped subtopic rather than scrolling a
      // large, lazily-built topic list in the widget test.
      await tester.enterText(find.byType(TextField), sample.subtopic);
      final mainTopic = find.text(questionBankHindiLabel(sample.topic)).first;
      await pumpUntilFound(tester, mainTopic);
      expect(mainTopic, findsOneWidget);
      expect(find.textContaining('उपलब्ध स्रोत-आधारित प्रश्न'), findsOneWidget);

      final subtopic = find.text(questionBankHindiLabel(sample.subtopic)).first;
      await pumpUntilFound(tester, subtopic);
      expect(subtopic, findsOneWidget);
      await tester.tap(subtopic);
      await pumpUntilFound(tester, find.text(sample.questionTextHindi));

      expect(
        find.byKey(ValueKey('pyq-candidate-${sample.candidateId}')),
        findsOneWidget,
      );
      expect(find.textContaining(sample.examName), findsOneWidget);
      expect(find.textContaining(sample.modelKeyOptionText), findsWidgets);
      expect(find.textContaining(sample.explanationHindi ?? ''), findsOneWidget);
      expect(find.textContaining('सत्यापित उत्तर:'), findsNothing);
    }
  });


  testWidgets(
      'SR-16 to SR-18 real candidates open under their mapped topic and subtopic',
      (tester) async {
    LocalPreviousPaperCandidates.resetForTests();
    addTearDown(LocalPreviousPaperCandidates.resetForTests);

    final samples = await loadAndPrimeCandidateSamples(
      assetPaths: const [
        'assets/question_bank/gk_20_dec_2026_sr16_q1_40_candidates.json',
        'assets/question_bank/gk_20_dec_2026_sr17_q1_100_candidates.json',
        'assets/question_bank/gk_20_dec_2026_sr18_q1_100_candidates.json',
      ],
      candidateIds: const [
        'GK20DEC26-SR-16-Q001',
        'GK20DEC26-SR-17-Q001',
        'GK20DEC26-SR-18-Q001',
      ],
    );

    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics') ||
          request.url.path.endsWith('/question-bank/previous-papers') ||
          request.url.path.endsWith('/question-bank/one-liners') ||
          request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100,
            'offset': 0,
            'returned': 0,
            'total_count': 0,
            'has_more': false,
          },
        });
      }
      return jsonResponse(
        {'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}},
        500,
      );
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    for (final sample in samples) {
      await tester.pumpWidget(MaterialApp(
        home: QuestionBankScreen(
          api: api,
          subjectId: sample.subject,
          enableContentSync: false,
          previousPapersOnly: true,
        ),
      ));

      // Filter to the candidate's mapped subtopic rather than scrolling a
      // large, lazily-built topic list in the widget test.
      await tester.enterText(find.byType(TextField), sample.subtopic);
      final mainTopic = find.text(questionBankHindiLabel(sample.topic)).first;
      await pumpUntilFound(tester, mainTopic);
      expect(mainTopic, findsOneWidget);
      final subtopic = find.text(questionBankHindiLabel(sample.subtopic)).first;
      await pumpUntilFound(tester, subtopic);
      expect(subtopic, findsOneWidget);
      await tester.tap(subtopic);
      await pumpUntilFound(tester, find.text(sample.questionTextHindi));

      expect(
        find.byKey(ValueKey('pyq-candidate-${sample.candidateId}')),
        findsOneWidget,
      );
      expect(find.textContaining(sample.examName), findsOneWidget);
      expect(find.textContaining(sample.modelKeyOptionText), findsWidgets);
      expect(find.textContaining(sample.explanationHindi ?? ''), findsOneWidget);
      expect(find.textContaining('सत्यापित उत्तर:'), findsNothing);
    }
  });


  testWidgets(
      'SR-30 Q59 opens in a clearly labelled local review group while canonical mapping is pending',
      (tester) async {
    LocalPreviousPaperCandidates.resetForTests();
    addTearDown(LocalPreviousPaperCandidates.resetForTests);
    final samples = await loadAndPrimeCandidateSamples(
      assetPaths: const [
        'assets/question_bank/gk_20_dec_2026_sr30_other_section_q58_79_candidates.json',
      ],
      candidateIds: const ['GK20DEC26-SR-30-Q059'],
    );
    final sample = samples.single;
    expect(sample.conceptId, isEmpty);
    expect(sample.topicLookupId, startsWith('local-review:'));

    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics') ||
          request.url.path.endsWith('/question-bank/previous-papers') ||
          request.url.path.endsWith('/question-bank/one-liners') ||
          request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {
            'limit': 100, 'offset': 0, 'returned': 0,
            'total_count': 0, 'has_more': false,
          },
        });
      }
      return jsonResponse(
        {'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}},
        500,
      );
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);

    await tester.pumpWidget(MaterialApp(
      home: QuestionBankScreen(
        api: api,
        subjectId: sample.subject,
        enableContentSync: false,
        previousPapersOnly: true,
      ),
    ));
    await tester.enterText(find.byType(TextField), sample.subtopic);
    final mainTopic = find.text(questionBankHindiLabel(sample.topic)).first;
    await pumpUntilFound(tester, mainTopic);
    expect(mainTopic, findsOneWidget);
    final subtopic = find.text(questionBankHindiLabel(sample.subtopic)).first;
    await pumpUntilFound(tester, subtopic);
    await tester.tap(subtopic);
    await pumpUntilFound(tester, find.text(sample.questionTextHindi));

    expect(find.byKey(ValueKey('pyq-candidate-${sample.candidateId}')), findsOneWidget);
    expect(find.textContaining('विषय-उपविषय की स्थायी मैपिंग की समीक्षा बाकी है'), findsOneWidget);
    expect(find.textContaining(sample.explanationHindi ?? ''), findsOneWidget);
    expect(find.textContaining('सत्यापित उत्तर:'), findsNothing);
  });

  testWidgets(
      'SR-21 Q1-Q20 candidates open under their mapped Previous Exam topics and subtopics',
      (tester) async {
    LocalPreviousPaperCandidates.resetForTests();
    addTearDown(LocalPreviousPaperCandidates.resetForTests);
    final samples = await loadAndPrimeCandidateSamples(
      assetPaths: const [
        'assets/question_bank/gk_20_dec_2026_sr21_q1_20_candidates.json',
      ],
      candidateIds: const [
        'GK20DEC26-SR-21-Q002',
        'GK20DEC26-SR-21-Q003',
        'GK20DEC26-SR-21-Q006',
        'GK20DEC26-SR-21-Q011',
        'GK20DEC26-SR-21-Q012',
        'GK20DEC26-SR-21-Q013',
        'GK20DEC26-SR-21-Q014',
        'GK20DEC26-SR-21-Q016',
        'GK20DEC26-SR-21-Q018',
        'GK20DEC26-SR-21-Q019',
        'GK20DEC26-SR-21-Q020',
      ],
    );
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/question-bank/topics') ||
          request.url.path.endsWith('/question-bank/previous-papers') ||
          request.url.path.endsWith('/question-bank/one-liners') ||
          request.url.path.endsWith('/question-bank/pending-one-liners')) {
        return jsonResponse({
          'items': [],
          'pagination': {'limit': 100, 'offset': 0, 'returned': 0, 'total_count': 0, 'has_more': false},
        });
      }
      return jsonResponse({'error': {'code': 'UNEXPECTED', 'message': 'Unexpected request.'}}, 500);
    });
    addTearDown(mock.close);
    final api = apiFor(mock);
    addTearDown(api.close);
    for (final sample in samples) {
      await tester.pumpWidget(MaterialApp(
        home: QuestionBankScreen(api: api, subjectId: sample.subject, enableContentSync: false, previousPapersOnly: true),
      ));
      await tester.enterText(find.byType(TextField), sample.subtopic);
      final mainTopic = find.text(questionBankHindiLabel(sample.topic)).first;
      await pumpUntilFound(tester, mainTopic);
      expect(mainTopic, findsOneWidget);
      final subtopic = find.text(questionBankHindiLabel(sample.subtopic)).first;
      await pumpUntilFound(tester, subtopic);
      expect(subtopic, findsOneWidget);
      await tester.tap(subtopic);
      await pumpUntilFound(tester, find.text(sample.questionTextHindi));
      expect(find.byKey(ValueKey('pyq-candidate-${sample.candidateId}')), findsOneWidget);
      expect(find.textContaining(sample.examName), findsOneWidget);
      expect(find.textContaining(sample.modelKeyOptionText), findsWidgets);
      expect(find.textContaining(sample.explanationHindi ?? ''), findsOneWidget);
      expect(find.textContaining('सत्यापित उत्तर:'), findsNothing);
    }
  });

}
