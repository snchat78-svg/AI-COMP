import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';



import 'package:ai_comp_mobile/data/local_question_bank_drafts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled Chapter 2 Hindi drafts include all five child sites', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    expect(items.length, 398);
    expect(LocalQuestionBankDrafts.totalCount, 398);

    final expected = <String, int>{
      'catalog.rajasthan_history_ancient_history_kalibangan': 311,
      'catalog.rajasthan_history_ancient_history_ahar_banas_culture': 48,
      'catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura_culture': 18,
      'catalog.rajasthan_history_ancient_history_bairat': 11,
      'catalog.rajasthan_history_ancient_history_matsya_janapada': 10,
    };
    for (final entry in expected.entries) {
      final childItems =
          await LocalQuestionBankDrafts.loadForConcept(entry.key);
      expect(childItems.length, entry.value, reason: entry.key);
      expect(childItems.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
      expect(childItems.every((item) => item.languageCode == 'hi'), isTrue);
      expect(childItems.every((item) => item.sourceEvidence.isNotEmpty), isTrue);
    }
  });

  test('local draft IDs are unique and never marked verified', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    expect(items.map((item) => item.oneLinerId).toSet().length, 398);
    expect(items.any((item) => item.verificationStatus == 'VERIFIED'), isFalse);
    expect(
      items.firstWhere((item) => item.oneLinerId == 'ch2_KAL-001').questionText,
      'कालीबंगा राजस्थान के किस जिले में स्थित है?',
    );
  });
}


  test('bundled Rajasthan parallel and dynasty candidates are packaged for offline study', () async {
    final parallelJson = jsonDecode(
      await rootBundle.loadString('assets/question_bank/rajasthan_parallel_subjects_drafts.json'),
    ) as Map<String, dynamic>;
    final parallel = (parallelJson['items'] as List).cast<Map<String, dynamic>>();
    final historyParallel = (jsonDecode(
      await rootBundle.loadString('assets/question_bank/rajasthan_history_parallel_drafts.json'),
    ) as List).cast<Map<String, dynamic>>();

    expect(parallel.length, 191);
    expect(historyParallel.length, 10);
    expect(398 + historyParallel.length + parallel.length, 599);

    final subjectCounts = <String, int>{};
    for (final item in parallel) {
      final subject = item['subject'] as String;
      subjectCounts[subject] = (subjectCounts[subject] ?? 0) + 1;
      expect(item['language_code'], 'hi');
      expect(item['verification_status'], 'NEEDS_REVIEW');
      expect((item['source_url'] as String).startsWith('https://'), isTrue);
      expect((item['source_evidence'] as String).trim().isNotEmpty, isTrue);
    }
    expect(subjectCounts, {
      'राजस्थान भूगोल': 62,
      'राजस्थान राजव्यवस्था एवं प्रशासन': 54,
      'राजस्थान कला एवं संस्कृति': 37,
      'राजस्थान अर्थव्यवस्था': 38,
    });

    final historyIds = historyParallel
        .map((item) => item['one_liner_id'] as String)
        .toSet();
    for (var number = 1; number <= 6; number++) {
      expect(historyIds.contains('HIS-RAT-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    expect(
      historyParallel.every((item) => item['verification_status'] == 'NEEDS_REVIEW'),
      isTrue,
    );
    final allIds = [
      ...parallel.map((item) => item['one_liner_id'] as String),
      ...historyIds,
    ];
    expect(allIds.toSet().length, allIds.length);
  });
