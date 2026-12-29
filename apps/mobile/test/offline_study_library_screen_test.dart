import 'package:ai_comp_mobile/screens/offline_study_library_screen.dart';
import 'package:ai_comp_mobile/models/preparation_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _subjectDefinitions = <Map<String, dynamic>>[
  {
    'subject_label': 'राजस्थान इतिहास',
    'topic_name': 'राजस्थान के प्राचीन सभ्यता स्थल',
    'count': 34,
    'first_label': 'कालीबंगा',
    'first_id': 'history.kalibanga',
  },
  {
    'subject_label': 'राजस्थान भूगोल',
    'topic_name': 'नदियाँ एवं अपवाह तंत्र',
    'count': 32,
    'first_label': 'लूणी नदी',
    'first_id': 'geography.luni',
  },
  {
    'subject_label': 'राजस्थान राजव्यवस्था एवं प्रशासन',
    'topic_name': 'प्रशासनिक व्यवस्था',
    'count': 21,
    'first_label': 'राज्य प्रशासन',
    'first_id': 'polity.administration',
  },
  {
    'subject_label': 'राजस्थान कला एवं संस्कृति',
    'topic_name': 'लोक कला और नृत्य',
    'count': 29,
    'first_label': 'कालबेलिया',
    'first_id': 'art.kalbelia',
  },
  {
    'subject_label': 'राजस्थान अर्थव्यवस्था',
    'topic_name': 'खनिज एवं उद्योग',
    'count': 21,
    'first_label': 'खनन अर्थव्यवस्था',
    'first_id': 'economy.mining',
  },
];

OfflineStudyLibraryData _fixture() {
  final subjects = _subjectDefinitions.map((definition) {
    final count = definition['count'] as int;
    final firstId = definition['first_id'] as String;
    final firstLabel = definition['first_label'] as String;
    final subtopics = List<Map<String, dynamic>>.generate(count, (index) => {
          'concept_id': index == 0 ? firstId : '$firstId.$index',
          'label': index == 0 ? firstLabel : 'उप-विषय ${index + 1}',
        });
    return <String, dynamic>{
      'subject_label': definition['subject_label'],
      'topic_groups': [
        {
          'topic_name': definition['topic_name'],
          'subtopics': subtopics.take(1).toList(growable: false),
        },
        {
          'topic_name': 'अन्य उप-विषय',
          'subtopics': subtopics.skip(1).toList(growable: false),
        },
      ],
    };
  }).toList(growable: false);

  final items = <Map<String, dynamic>>[
    {
      'one_liner_id': 'luni-1',
      'concept_id': 'geography.luni',
      'question_text': 'राजस्थान के मरुस्थलीय क्षेत्र की प्रमुख नदी प्रणाली कौन-सी है?',
      'answer_text': 'लूणी नदी और उसकी सहायक नदियाँ।',
      'source_evidence': 'राजस्थान का भौगोलिक परिचय, नदी प्रणाली अनुभाग।',
      'source_url': 'https://environment.rajasthan.gov.in/example',
      'verification_status': 'NEEDS_REVIEW',
      'language_code': 'hi',
    },
  ];
  for (var i = 1; i < 520; i++) {
    items.add({
      'one_liner_id': 'fixture-$i',
      'concept_id': 'history.kalibanga',
      'question_text': 'परीक्षण प्रश्न संख्या $i क्या है?',
      'answer_text': 'परीक्षण उत्तर संख्या $i।',
      'source_evidence': 'परीक्षण स्रोत, अनुभाग $i।',
      'source_url': 'https://example.gov.in/source/$i',
      'verification_status': 'NEEDS_REVIEW',
      'language_code': 'hi',
    });
  }
  return OfflineStudyLibraryData(subjects: subjects, questions: items);


}

Future<void> _pumpLibrary(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 1));
  await tester.pumpAndSettle();
  expect(find.text('520'), findsNothing);
  expect(find.text('One-Liners'), findsNothing);
  expect(find.textContaining('समीक्षा बाकी'), findsNothing);
}

Future<void> _scrollToText(WidgetTester tester, String value) async {
  final finder = find.text(value);
  for (var attempt = 0; attempt < 12 && finder.evaluate().isEmpty; attempt++) {
    await tester.drag(find.byType(ListView).first, const Offset(0, -420));
    await tester.pumpAndSettle();
  }
  expect(finder, findsWidgets, reason: 'Could not scroll to "$value".');
  await tester.ensureVisible(finder.first);
  await tester.pumpAndSettle();
}

Widget _testApp() => MaterialApp(
      home: OfflineStudyLibraryScreen(dataLoader: () async => _fixture()),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('offline Rajasthan library exposes all five subjects and 137 concepts',
      (tester) async {
    await tester.pumpWidget(_testApp());
    await _pumpLibrary(tester);

    expect(find.text('राजस्थान अध्ययन लाइब्रेरी'), findsOneWidget);
    expect(find.text('137'), findsOneWidget);
    const subjectIcons = <String, IconData>{
      'राजस्थान इतिहास': Icons.history_edu_rounded,
      'राजस्थान भूगोल': Icons.public_rounded,
      'राजस्थान राजव्यवस्था एवं प्रशासन': Icons.account_balance_rounded,
      'राजस्थान कला एवं संस्कृति': Icons.palette_rounded,
      'राजस्थान अर्थव्यवस्था': Icons.currency_rupee_rounded,
    };
    for (final subject in _subjectDefinitions) {
      final label = subject['subject_label'] as String;
      await _scrollToText(tester, label);
      final subjectCard = find.ancestor(
        of: find.text(label),
        matching: find.byType(Card),
      ).first;
      expect(
        find.descendant(of: subjectCard, matching: find.byIcon(subjectIcons[label]!)),
        findsOneWidget,
        reason: '$label should use its own clear subject icon.',
      );
    }
  });

  testWidgets('offline browsing opens Geography topic and Hindi one-liner answers',
      (tester) async {
    await tester.pumpWidget(_testApp());
    await _pumpLibrary(tester);

    await _scrollToText(tester, 'राजस्थान भूगोल');
    await tester.tap(find.text('राजस्थान भूगोल'));
    await tester.pumpAndSettle();

    await _scrollToText(tester, 'नदियाँ एवं अपवाह तंत्र');
    await tester.tap(find.text('नदियाँ एवं अपवाह तंत्र'));
    await tester.pumpAndSettle();

    await _scrollToText(tester, 'लूणी नदी');
    await tester.tap(find.text('लूणी नदी').last);
    await tester.pumpAndSettle();

    expect(
      find.textContaining('राजस्थान के मरुस्थलीय क्षेत्र की प्रमुख नदी प्रणाली कौन-सी है?'),
      findsOneWidget,
    );
    expect(find.textContaining('लूणी नदी और उसकी सहायक नदियाँ।'), findsOneWidget);
    expect(find.textContaining('स्रोत-संदर्भ:'), findsWidgets);
  });

  testWidgets('empty planned subtopic is clearly marked rather than inventing questions',
      (tester) async {
    await tester.pumpWidget(_testApp());
    await _pumpLibrary(tester);

    await _scrollToText(tester, 'राजस्थान अर्थव्यवस्था');
    await tester.tap(find.text('राजस्थान अर्थव्यवस्था'));
    await tester.pumpAndSettle();

    await _scrollToText(tester, 'खनिज एवं उद्योग');
    await tester.tap(find.text('खनिज एवं उद्योग'));
    await tester.pumpAndSettle();

    await _scrollToText(tester, 'खनन अर्थव्यवस्था');
    await tester.tap(find.text('खनन अर्थव्यवस्था'));
    await tester.pumpAndSettle();

    expect(find.text('इस उप-विषय के प्रश्न तैयारी में हैं'), findsOneWidget);
  });


  testWidgets('unified library lists additional catalogue subjects without claiming they are offline',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: OfflineStudyLibraryScreen(
        dataLoader: () async => _fixture(),
        onlineSubjects: const [
          QuestionBankSubject(
            subjectId: 'Rajasthan History',
            subjectLabel: 'Rajasthan History',
            conceptCount: 34,
          ),
          QuestionBankSubject(
            subjectId: 'Indian History',
            subjectLabel: 'भारतीय इतिहास',
            conceptCount: 23,
          ),
        ],
      ),
    ));
    await _pumpLibrary(tester);

    expect(find.text('सभी उपलब्ध विषय'), findsOneWidget);
    expect(find.text('भारतीय इतिहास'), findsOneWidget);
    expect(find.text('23 विषय • इंटरनेट चाहिए'), findsOneWidget);
    expect(find.text('राजस्थान इतिहास'), findsOneWidget);
  });


  test('expanded offline catalogue loads eight subjects and all 2962 bundled questions', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final labels = data.subjects
        .map((subject) => subject['subject_label'] as String)
        .toSet();

    expect(labels, containsAll(const [
      'राजस्थान इतिहास',
      'राजस्थान भूगोल',
      'राजस्थान राजव्यवस्था एवं प्रशासन',
      'राजस्थान कला एवं संस्कृति',
      'राजस्थान अर्थव्यवस्था',
      'हिन्दी भाषा',
      'अंग्रेज़ी भाषा',
      'जनसंपर्क एवं पत्रकारिता',
    ]));
    expect(labels, hasLength(8));
    expect(data.questions, hasLength(2962));
  });

  test('main bundled offline library exposes all Rajasthan Ko Jano Class IX questions by concept', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final koJanoRows = data.questions
        .where((item) => (item['one_liner_id'] as String).startsWith('RKJ9-'))
        .toList(growable: false);

    expect(koJanoRows.length, 313);
    expect(data.itemsForConcept(
      'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_folk_deities',
    ).any((item) => item['one_liner_id'] == 'RKJ9-014'), isTrue);
    expect(data.itemsForConcept(
      'catalog.rajasthan_art_and_culture_religion_and_philosophy_rishis_and_hermitages',
    ).length, 11);

    final artCulture = data.subjects.singleWhere(
      (subject) => subject['subject_label'] == 'राजस्थान कला एवं संस्कृति',
    );
    final newTopicNames = (artCulture['topic_groups'] as List)
        .whereType<Map>()
        .map((group) => group['topic_name'])
        .toSet();
    expect(newTopicNames, containsAll([
      'धर्म एवं दर्शन',
      'शिक्षा एवं साहित्य',
      'सामाजिक जीवन एवं परंपराएँ',
      'वैज्ञानिक परंपराएँ',
    ]));
  });

  test('main bundled offline library exposes Class X Part 2 Chapter 1 questions by topic', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final classTenRows = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 1 && number <= 33;
    }).toList(growable: false);
    expect(classTenRows.length, 33);
    expect(classTenRows.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(classTenRows.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(classTenRows.every((item) => (item['source_evidence'] as String).contains('मुद्रित पृ.')), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_historical_regions_historical_regional_names').length, 2);
    expect(data.itemsForConcept('catalog.rajasthan_geography_rivers_and_drainage_river_basin_classification').length, 8);
    expect(data.itemsForConcept('catalog.rajasthan_economy_trade_and_commerce_merchant_families').length, 3);
    final history = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान इतिहास');
    expect((history['topic_groups'] as List).whereType<Map>().map((group) => group['topic_name']), contains('ऐतिहासिक प्रदेश एवं क्षेत्रीय नाम'));
    final economy = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान अर्थव्यवस्था');
    expect((economy['topic_groups'] as List).whereType<Map>().map((group) => group['topic_name']), contains('व्यापार एवं वाणिज्य'));
  });

  test('offline library exposes RBSE Class X Part 2 Chapter 2 drafts by topic', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final chapterTwo = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 34 && number <= 46;
    }).toList(growable: false);
    expect(chapterTwo.length, 13);
    expect(chapterTwo.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(chapterTwo.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_ancient_history_stone_age_sites_bagor_tilwara').length, 4);
    final history = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान इतिहास');
    final ancient = (history['topic_groups'] as List)
        .whereType<Map>()
        .singleWhere((group) => group['topic_name'] == 'राजस्थान के प्राचीन सभ्यता स्थल');
    expect((ancient['subtopics'] as List).whereType<Map>().any(
      (item) => item['concept_id'] == 'catalog.rajasthan_history_ancient_history_stone_age_sites_bagor_tilwara',
    ), isTrue);
  });

  test('main bundled offline library includes Batch 22 Police Administration and Chand Baori Q&A', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final police = data.itemsForConcept(
      'catalog.rajasthan_polity_and_administration_administration_and_law_police_administration',
    );
    final stepwells = data.itemsForConcept(
      'catalog.rajasthan_art_and_culture_architecture_and_heritage_stepwells',
    );
    expect(police.length, 10);
    expect(stepwells.length, 13);
    expect(police.map((item) => item['one_liner_id']).toSet().length, 10);
    expect(stepwells.map((item) => item['one_liner_id']).toSet().length, 13);
    expect(police.first['one_liner_id'], 'RPO-POL-001');
    expect(stepwells.first['one_liner_id'], 'RAC-SW-001');
    for (final item in [...police, ...stepwells]) {
      expect(item['language_code'], 'hi');
      expect(item['verification_status'], 'NEEDS_REVIEW');
      expect((item['source_url'] as String).startsWith('https://'), isTrue);
      expect((item['source_evidence'] as String).trim().isNotEmpty, isTrue);
    }
  });


  test('offline library exposes Class X Part 2 Chapter 2 parallel candidates by existing topic', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final parallel = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 47 && number <= 59;
    }).toList(growable: false);
    expect(parallel.length, 13);
    expect(parallel.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(parallel.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(parallel.every((item) => (item['source_url'] as String).contains('apnigovt.com')), isTrue);
    expect(parallel.every((item) => (item['source_evidence'] as String).contains('मिलान नहीं किया गया')), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura_culture')
        .any((item) => item['one_liner_id'] == 'RKJ10P2-047'), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_ancient_history_kalibangan')
        .any((item) => item['one_liner_id'] == 'RKJ10P2-049'), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_ancient_history_ahar_banas_culture')
        .any((item) => item['one_liner_id'] == 'RKJ10P2-054'), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_ancient_history_bairat')
        .any((item) => item['one_liner_id'] == 'RKJ10P2-058'), isTrue);
  });



  test('offline library exposes RBSE Class X Part 2 Chapter 3 drafts under mapped history concepts', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final chapterThree = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 60 && number <= 149;
    }).toList(growable: false);
    expect(chapterThree.length, 90);
    expect(chapterThree.map((item) => item['one_liner_id']).toSet().length, 90);
    expect(chapterThree.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(chapterThree.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(chapterThree.every((item) => (item['source_evidence'] as String).contains('मुद्रित पृ.')), isTrue);
    expect(chapterThree.every((item) => (item['source_evidence'] as String).contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_medieval_rajasthan_early_muslim_invasions_and_resistance')
        .any((item) => item['one_liner_id'] == 'RKJ10P2-060'), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_major_dynasties_gurjara_pratihara')
        .any((item) => item['one_liner_id'] == 'RKJ10P2-062'), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_battles_and_treaties_battle_of_kasindra')
        .any((item) => item['one_liner_id'] == 'RKJ10P2-069'), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_battles_and_treaties_battles_of_tarain')
        .any((item) => item['one_liner_id'] == 'RKJ10P2-070'), isTrue);
    final history = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान इतिहास');
    final groups = (history['topic_groups'] as List).whereType<Map>().toList();
    final dynasties = groups.singleWhere((group) => group['topic_name'] == 'प्रमुख राजवंश');
    final battles = groups.singleWhere((group) => group['topic_name'] == 'युद्ध एवं संधियाँ');
    final medieval = groups.singleWhere((group) => group['topic_name'] == 'मध्यकालीन राजस्थान');
    expect((dynasties['subtopics'] as List).whereType<Map>().any(
      (item) => item['concept_id'] == 'catalog.rajasthan_history_major_dynasties_gurjara_pratihara',
    ), isTrue);
    expect((battles['subtopics'] as List).whereType<Map>().any(
      (item) => item['concept_id'] == 'catalog.rajasthan_history_battles_and_treaties_battle_of_giri_sumel',
    ), isTrue);
    expect((medieval['subtopics'] as List).whereType<Map>().any(
      (item) => item['concept_id'] == 'catalog.rajasthan_history_medieval_rajasthan_early_muslim_invasions_and_resistance',
    ), isTrue);
  });


  test('offline library exposes RBSE Class X Part 2 Chapter 4 drafts by riyasat and reform topics', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final chapterFour = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 150 && number <= 260;
    }).toList(growable: false);
    expect(chapterFour.length, 111);
    expect(chapterFour.map((item) => item['one_liner_id']).toSet().length, 111);
    expect(chapterFour.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(chapterFour.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(chapterFour.every((item) => (item['source_evidence'] as String).contains('मुद्रित पृ.')), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_princely_states_jhalawar').length, 2);
    expect(data.itemsForConcept('catalog.rajasthan_history_social_reform_sati_abolition').length, 5);
    expect(data.itemsForConcept('catalog.rajasthan_history_modern_education_education_in_princely_states').length, 12);
    expect(data.itemsForConcept('catalog.rajasthan_history_princely_cultural_heritage_literature_and_libraries').length, 7);
    final history = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान इतिहास');
    final groups = (history['topic_groups'] as List).whereType<Map>().toList();
    expect(groups.any((group) => group['topic_name'] == 'राजपूताना की प्रमुख रियासतें एवं ठिकाने'), isTrue);
    expect(groups.any((group) => group['topic_name'] == 'रियासतों में सामाजिक सुधार'), isTrue);
    expect(groups.any((group) => group['topic_name'] == 'रियासतों में आधुनिक शिक्षा का प्रसार'), isTrue);
    expect(groups.any((group) => group['topic_name'] == 'रियासतों के लोककल्याणकारी एवं प्रशासनिक कार्य'), isTrue);
    expect(groups.any((group) => group['topic_name'] == 'रियासतों की कला, स्थापत्य एवं साहित्य'), isTrue);
  });


  test('offline library exposes RBSE Class X Part 2 Chapter 5 drafts', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final chapterFive = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 261 && number <= 366;
    }).toList(growable: false);
    expect(chapterFive.length, 106);
    expect(chapterFive.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(chapterFive.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
  });

  test('offline library exposes RBSE Class X Part 2 Chapter 6 under mapped 1857 history subtopics', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final chapterSix = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 367 && number <= 490;
    }).toList(growable: false);
    expect(chapterSix.length, 124);
    expect(chapterSix.map((item) => item['one_liner_id']).toSet().length, 124);
    expect(chapterSix.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(chapterSix.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(chapterSix.every((item) => (item['source_evidence'] as String).contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_auwa_erinpura').length, 20);
    expect(data.itemsForConcept('catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_kota').length, 16);
    expect(data.itemsForConcept('catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_tantya_tope').length, 10);
    expect(data.itemsForConcept('catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_leaders_nature').length, 5);
    final history = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान इतिहास');
    final group = (history['topic_groups'] as List).whereType<Map>()
        .singleWhere((item) => item['topic_name'] == 'स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण');
    final labels = (group['subtopics'] as List).whereType<Map>()
        .map((item) => item['label']).toSet();
    expect(labels, containsAll([
      '1857 की पृष्ठभूमि, कारण एवं कारतूस विवाद',
      'क्रांति की योजना एवं अखिल भारतीय प्रसार',
      'राजस्थान की सैनिक छावनियाँ एवं अधिकारी',
      'नसीराबाद एवं नीमच का विद्रोह',
      'अन्य रियासतों में विद्रोह एवं जनभागीदारी',
      'एरिनपुरा, आऊवा एवं चेलावास',
      'कोटा का जनविद्रोह',
      'तांत्या टोपे का राजस्थान अभियान',
      'क्रांति का स्वरूप एवं प्रमुख क्रांतिकारी',
      '1857 के परिणाम एवं महत्व',
    ]));
  });


  test('offline library exposes RBSE Class X Part 2 Chapter 7 under mapped public-awakening, regional-peasant and tribal subtopics', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final chapterSeven = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 491 && number <= 676;
    }).toList(growable: false);
    expect(chapterSeven.length, 186);
    expect(chapterSeven.map((item) => item['one_liner_id']).toSet().length, 186);
    expect(chapterSeven.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(chapterSeven.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(chapterSeven.every((item) => (item['source_evidence'] as String).contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(data.itemsForConcept('catalog.rajasthan_history_peasant_and_tribal_movements_bijolia_movement').length, greaterThanOrEqualTo(18));
    expect(data.itemsForConcept('catalog.rajasthan_history_peasant_and_tribal_movements_praja_mandal_movements').length, greaterThanOrEqualTo(45));
    expect(data.itemsForConcept('catalog.rajasthan_history_peasant_and_tribal_movements_govind_guru_mangarh').length, 11);
    expect(data.itemsForConcept('catalog.rajasthan_history_peasant_and_tribal_movements_meena_mer_resistance').length, 6);
    final history = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान इतिहास');
    final movementGroup = (history['topic_groups'] as List).whereType<Map>()
        .singleWhere((item) => item['topic_name'] == 'किसान एवं जनजातीय आंदोलन');
    final movementLabels = (movementGroup['subtopics'] as List).whereType<Map>()
        .map((item) => item['label']).toSet();
    expect(movementLabels, containsAll([
      'अलवर एवं मेव किसान आंदोलन','मारवाड़ किसान आंदोलन','सीकर एवं शेखावाटी किसान आंदोलन',
      'बीकानेर किसान आंदोलन','बूंदी किसान आंदोलन','गोविंद गुरु एवं मानगढ़ आंदोलन','मीणा एवं मेर प्रतिरोध आंदोलन',
    ]));
    final freedomGroup = (history['topic_groups'] as List).whereType<Map>()
        .singleWhere((item) => item['topic_name'] == 'स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण');
    final freedomLabels = (freedomGroup['subtopics'] as List).whereType<Map>()
        .map((item) => item['label']).toSet();
    expect(freedomLabels, containsAll(['जनजागृति, प्रेस एवं साहित्यिक चेतना','महिला स्वतंत्रता सेनानी']));
  });

  test('offline library exposes Class X Part 2 Chapter 9 across economy, geography and polity', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final chapterNine = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 677 && number <= 877;
    }).toList(growable: false);
    expect(chapterNine.length, 201);
    expect(chapterNine.map((item) => item['one_liner_id']).toSet().length, 201);
    expect(chapterNine.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(chapterNine.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(chapterNine.every((item) => (item['source_evidence'] as String).contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(chapterNine.where((item) => item['concept_id'] == 'catalog.rajasthan_economy_agriculture_and_livestock_land_classification_and_revenue').length, 21);
    expect(chapterNine.where((item) => item['concept_id'] == 'catalog.rajasthan_economy_agriculture_and_livestock_land_revenue_collection').length, 6);
    expect(chapterNine.where((item) => item['concept_id'] == 'catalog.rajasthan_economy_minerals_and_industry_glass_and_chemical_industries').length, 9);
    expect(chapterNine.where((item) => item['concept_id'] == 'catalog.rajasthan_economy_trade_and_commerce_export_commodities').length, 2);
    expect(chapterNine.where((item) => item['concept_id'] == 'catalog.rajasthan_polity_and_administration_state_government_governor').length, 25);
    expect(chapterNine.where((item) => item['concept_id'] == 'catalog.rajasthan_polity_and_administration_local_self_government_panchayati_raj').length, 4);

    final economy = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान अर्थव्यवस्था');
    final groups = (economy['topic_groups'] as List).whereType<Map>().toList();
    final agriculture = groups.singleWhere((group) => group['topic_name'] == 'कृषि एवं पशुपालन');
    final industries = groups.singleWhere((group) => group['topic_name'] == 'खनिज एवं उद्योग');
    final trade = groups.singleWhere((group) => group['topic_name'] == 'व्यापार एवं वाणिज्य');
    expect((agriculture['subtopics'] as List).whereType<Map>().map((item) => item['label']), contains('भूमि वर्गीकरण एवं ऐतिहासिक लगान व्यवस्था'));
    expect((industries['subtopics'] as List).whereType<Map>().map((item) => item['label']), containsAll([
      'कृषि-आधारित उद्योग','काँच एवं रासायनिक उद्योग','ऊन एवं इंजीनियरिंग उद्योग','लघु एवं कुटीर उद्योग'
    ]));
    expect((trade['subtopics'] as List).whereType<Map>().map((item) => item['label']), contains('राजस्थान की प्रमुख निर्यात वस्तुएँ'));
  });


  test('offline library exposes all Chapter 10 candidates in their canonical topic concepts', () async {
    final data = await OfflineStudyLibraryScreen.loadLibraryData();
    final chapterTen = data.questions.where((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 878 && number <= 1023;
    }).toList(growable: false);
    expect(chapterTen.length, 146);
    expect(chapterTen.map((item) => item['one_liner_id']).toSet().length, 146);
    expect(chapterTen.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(chapterTen.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(chapterTen.every((item) => (item['source_evidence'] as String).contains('अध्याय 10')), isTrue);
    expect(chapterTen.every((item) => (item['source_evidence'] as String).contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(chapterTen.every((item) => (item['source_evidence'] as String).contains('PDF पृ.')), isTrue);
    expect(chapterTen.every((item) => (item['source_evidence'] as String).contains('मुद्रित पृ.')), isTrue);
    expect(chapterTen.where((item) => item['concept_id'] == 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_dnt_nt_snt_communities').length, 21);
    expect(chapterTen.where((item) => item['concept_id'] == 'catalog.rajasthan_polity_and_administration_administration_and_law_nomadic_community_welfare').length, 24);
    expect(chapterTen.where((item) => item['concept_id'] == 'catalog.rajasthan_economy_planning_and_development_panch_gaurav_program').length, 14);
    expect(chapterTen.where((item) => item['concept_id'] == 'catalog.rajasthan_art_and_culture_folk_dance_and_music_kalbelia_dance').length, 6);

    final culture = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान कला एवं संस्कृति');
    final cultureGroups = (culture['topic_groups'] as List).whereType<Map>().toList();
    final communities = cultureGroups.singleWhere((group) => group['topic_name'] == 'भाषा, जनजातियाँ एवं परंपराएँ');
    final nomadic = (communities['subtopics'] as List).whereType<Map>().map((item) => item['label']).toSet();
    expect(nomadic, contains('विमुक्त, घुमंतू एवं अर्ध-घुमंतू समुदाय'));

    final economy = data.subjects.singleWhere((subject) => subject['subject_label'] == 'राजस्थान अर्थव्यवस्था');
    final economyGroups = (economy['topic_groups'] as List).whereType<Map>().toList();
    final planning = economyGroups.singleWhere((group) => group['topic_name'] == 'योजना एवं विकास');
    expect((planning['subtopics'] as List).whereType<Map>().map((item) => item['label']), contains('पंच गौरव कार्यक्रम एवं जिला नियोजन'));
  });

}

