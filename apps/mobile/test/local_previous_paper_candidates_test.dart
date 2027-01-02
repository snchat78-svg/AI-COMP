import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ai_comp_mobile/data/local_previous_paper_candidates.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // Bundled candidates are immutable; reuse the parsed cache across tests.
  // Resetting after every test re-parses the full 3,488-record bank repeatedly.

  test('bundled RPSC previous-paper candidates contain 4350 review-only candidate appearances', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();

    expect(items, hasLength(4350));
    expect(items.map((item) => item.candidateId).toSet(), hasLength(4350));
    expect(items.every((item) => item.topicLookupId.isNotEmpty), isTrue);
    final localOnlyMappings = items.where((item) => item.conceptId.isEmpty).toList();
    expect(localOnlyMappings, hasLength(690));
    expect(
      localOnlyMappings.every((item) =>
          item.canonicalMappingStatus.contains('SUBTOPIC_REVIEW_PENDING') &&
          item.topicLookupId.startsWith('local-review:')),
      isTrue,
    );
    final sr30PendingMappingRows = localOnlyMappings
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-30-Q'))
        .toList(growable: false);
    expect(sr30PendingMappingRows, hasLength(22));
    expect(
      sr30PendingMappingRows.map((item) => item.questionNumber).toSet(),
      Set<int>.from(List<int>.generate(22, (index) => index + 58)),
    );
    final sr36Rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-36-Q')).toList();
    expect(sr36Rows, hasLength(100));
    expect(sr36Rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(100, (index) => index + 1)));
    expect(sr36Rows.where((item) => item.conceptId.isEmpty), hasLength(50));
    expect(items.every((item) => item.optionsHindi.length == 4 || item.answerReviewFlag.contains('RAW_OCR_BLOCK')), isTrue);
    expect(items.every((item) => item.reviewStatus == 'NEEDS_REVIEW'), isTrue);
    expect(
      items.every((item) =>
          item.previousYearPaperLane ==
              'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
          item.liveDatabaseWrite == false),
      isTrue,
    );
    expect(items.where((item) => item.examName.contains('Senior Teacher')), hasLength(400));
    expect(items.where((item) => item.examName.contains('Junior Legal Officer')), hasLength(150));
  });



  test('SR-2 exposes 149 raw OCR questions and excludes final-key-deleted Q25', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr2 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-2-Q'))
        .toList(growable: false);
    expect(sr2, hasLength(149));
    expect(
      sr2.map((item) => item.questionNumber).toSet(),
      Set<int>.from(List<int>.generate(150, (index) => index + 1)..remove(25)),
    );
    expect(sr2.every((item) =>
        item.optionsHindi.isEmpty &&
        item.modelKeyOptionNumber == 0 &&
        item.answerKeyStatus == 'FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING' &&
        item.answerReviewFlag.contains('RAW_OCR_BLOCK') &&
        item.originalQuestionTextEnglish?.isNotEmpty == true &&
        item.topicLookupId.startsWith('local-review:')), isTrue);
    expect(sr2.every((item) => item.questionNumber != 25), isTrue);
  });

  test('SR-3 Q41-Q150 and SR-4 Q41-Q150 except deleted Q139 load as review-only bilingual candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr3 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-3-Q') &&
        item.questionNumber >= 41).toList(growable: false);
    final sr4 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-4-Q') &&
        item.questionNumber >= 41).toList(growable: false);
    expect(sr3, hasLength(110));
    expect(sr4, hasLength(109));
    expect(sr3.every((item) =>
        item.optionsHindi.length == 4 &&
        item.optionsEnglish.length == 4 &&
        item.modelKeyOptionNumber >= 1 &&
        item.explanationHindi == null &&
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.topicLookupId.startsWith('local-review:')), isTrue);
    expect(sr4.every((item) =>
        item.optionsHindi.length == 4 &&
        item.optionsEnglish.length == 4 &&
        item.modelKeyOptionNumber >= 1 &&
        item.explanationHindi == null &&
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.topicLookupId.startsWith('local-review:') &&
        item.questionNumber != 139), isTrue);
  });

  test('SR-1 Q1-Q100 are page-image matched and reconciled to the official 2026 final key; deleted Q52 is excluded', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr1 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-1-Q'))
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      1: 1, 2: 4, 3: 2, 4: 3, 5: 4,
      6: 2, 7: 3, 8: 3, 9: 1, 10: 2,
      11: 1, 12: 4, 13: 3, 14: 4, 15: 3,
      16: 4, 17: 2, 18: 4, 19: 2, 20: 1,
      21: 3, 22: 3, 23: 3, 24: 4, 25: 1,
      26: 2, 27: 3, 28: 1, 29: 2, 30: 1,
      31: 1, 32: 4, 33: 2, 34: 3, 35: 2,
      36: 3, 37: 2, 38: 2, 39: 4, 40: 1,
      41: 4, 42: 3, 43: 1, 44: 1, 45: 3,
      46: 4, 47: 3, 48: 4, 49: 3, 50: 2,
      51: 3, 53: 1, 54: 2, 55: 4, 56: 3,
      57: 2, 58: 2, 59: 3, 60: 2, 61: 1,
      62: 1, 63: 2, 64: 4, 65: 2, 66: 4,
      67: 3, 68: 3, 69: 3, 70: 4, 71: 4,
      72: 4, 73: 3, 74: 3, 75: 1, 76: 3,
      77: 1, 78: 2, 79: 2, 80: 2, 81: 4,
      82: 4, 83: 3, 84: 2, 85: 4, 86: 2,
      87: 1, 88: 1, 89: 2, 90: 2, 91: 1,
      92: 1, 93: 1, 94: 4, 95: 3, 96: 2,
      97: 3, 98: 3, 99: 2, 100: 3,
    };
    expect(sr1, hasLength(99));
    expect(sr1.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    expect(sr1.any((item) => item.questionNumber == 52), isFalse);
    for (final item in sr1) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.topicLookupId, isNotEmpty);
      expect(item.canonicalMappingStatus, contains('CONCEPT_MAPPED_NEEDS_INDEPENDENT_TOPIC_REVIEW'));
      final expectedPage = item.questionNumber <= 6
          ? 2
          : item.questionNumber <= 11
              ? 3
              : item.questionNumber <= 16
                  ? 4
                  : item.questionNumber <= 21
                      ? 5
                      : item.questionNumber <= 24
                          ? 6
                          : item.questionNumber <= 27
                              ? 7
                              : item.questionNumber <= 32
                                  ? 8
                                  : item.questionNumber <= 37
                                      ? 9
                                      : item.questionNumber <= 42
                                          ? 10
                                          : item.questionNumber <= 48
                                              ? 11
                                              : item.questionNumber <= 54
                                                  ? 12
                                                  : item.questionNumber <= 60
                                                      ? 13
                                                      : item.questionNumber <= 63
                                                          ? 14
                                                          : item.questionNumber <= 66
                                                              ? 15
                                                              : item.questionNumber <= 71
                                                                  ? 16
                                                                  : item.questionNumber <= 75
                                                                      ? 17
                                                                      : item.questionNumber <= 78
                                                                          ? 18
                                                                          : item.questionNumber <= 82
                                                                              ? 19
                                                                              : item.questionNumber <= 88
                                                                                  ? 20
                                                                                  : item.questionNumber <= 94
                                                                                      ? 21
                                                                                      : 22;
      expect(item.pdfPage, expectedPage);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/1.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-06-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(sr1.firstWhere((item) => item.questionNumber == 54).conceptId, 'catalog.indian_statistics_moments_skewness_dispersion');
    expect(sr1.firstWhere((item) => item.questionNumber == 58).answerReviewFlag, 'SYSTEMATIC_SAMPLING_NOTATION_REQUIRES_INDEPENDENT_REVIEW');
    expect(sr1.firstWhere((item) => item.questionNumber == 71).conceptId, 'catalog.indian_economy_money_supply_and_monetary_aggregates');
    expect(sr1.firstWhere((item) => item.questionNumber == 77).conceptId, 'catalog.indian_economy_multidimensional_poverty');
    expect(sr1.firstWhere((item) => item.questionNumber == 80).conceptId, 'catalog.rajasthan_economy_planning_and_development_education_and_scholarship_programmes');
    expect(sr1.firstWhere((item) => item.questionNumber == 91).conceptId, 'catalog.indian_science_information_technology_and_digital_productivity');
    expect(sr1.firstWhere((item) => item.questionNumber == 100).conceptId, 'catalog.indian_science_information_technology_and_digital_productivity');
    for (final questionNumber in List<int>.generate(10, (index) => index + 61)) {
      final item = sr1.firstWhere((candidate) => candidate.questionNumber == questionNumber);
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
    }
  });

  test('SR-3 and SR-4 Q1-Q40 are separate Hindi final-key mapped review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr3 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-3-Q') && item.questionNumber <= 40)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    final sr4 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-4-Q') && item.questionNumber <= 40)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));

    expect(sr3, hasLength(40));
    expect(sr4, hasLength(40));
    expect(
      sr3.map((item) => item.questionNumber).toSet(),
      Set<int>.from(List<int>.generate(40, (index) => index + 1)),
    );
    expect(
      sr4.map((item) => item.questionNumber).toSet(),
      Set<int>.from(List<int>.generate(40, (index) => index + 1)),
    );
    expect((sr3.map((item) => item.candidateId).toSet()..addAll(sr4.map((item) => item.candidateId))).length, 80);

    for (final item in sr3) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, inInclusiveRange(1, 4));
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, greaterThan(0));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/3.'));
      expect(item.answerKeyStatus, 'RPSC_FINAL_ANSWER_KEY');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    for (final item in sr4) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, inInclusiveRange(1, 4));
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, greaterThan(0));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/4.'));
      expect(item.answerKeyStatus, 'RPSC_FINAL_ANSWER_KEY_WITH_Q139_DELETED');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-21 Q1-Q20 are source-image matched Hindi review candidates with RPSC model-key answers', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr21 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-21-Q') && item.questionNumber <= 20)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      1: 1, 2: 4, 3: 3, 4: 3, 5: 3,
      6: 4, 7: 4, 8: 1, 9: 2, 10: 2,
      11: 3, 12: 2, 13: 4, 14: 1, 15: 3,
      16: 1, 17: 3, 18: 4, 19: 2, 20: 1,
    };
    expect(sr21, hasLength(20));
    expect(sr21.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr21) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.conceptId, isNot(startsWith('catalog.catalog.')));
      final expectedPage = item.questionNumber <= 5
          ? 2
          : item.questionNumber <= 11
              ? 3
              : item.questionNumber <= 18
                  ? 4
                  : 5;
      expect(item.pdfPage, expectedPage);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.answerReviewStatus, contains('FINAL_KEY_RECONCILIATION_PENDING'));
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-21 Q22, Q23, Q25, Q27, Q29 and Q30 are mapped Hindi review candidates; unclear/conflicted rows are held', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr21 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-21-Q') &&
        item.questionNumber >= 21 &&
        item.questionNumber <= 30).toList(growable: false);
    expect(sr21, hasLength(6));
    const expectedKeys = <int,int>{
      22: 1, 23: 4, 25: 3, 27: 4, 29: 1, 30: 2,
    };
    expect(sr21.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr21) {
      expect(item.candidateId.startsWith('GK20DEC26-SR-21-Q'), isTrue);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(5, 7));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(sr21.any((item) => item.questionNumber == 21), isFalse);
    expect(sr21.any((item) => item.questionNumber == 24), isFalse);
    expect(sr21.any((item) => item.questionNumber == 26), isFalse);
    expect(sr21.any((item) => item.questionNumber == 28), isFalse);
  });

  test('SR-21 Q31-Q40 adds nine clear source questions and holds unreadable Q36', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr21 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-21-Q') &&
        item.questionNumber >= 31 &&
        item.questionNumber <= 40).toList(growable: false);
    const expectedKeys = <int,int>{
      31: 2, 32: 4, 33: 2, 34: 1, 35: 1, 37: 1, 38: 2, 39: 4, 40: 3,
    };
    expect(sr21, hasLength(9));
    expect(sr21.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr21) {
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(7, 9));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(sr21.any((item) => item.questionNumber == 36), isFalse);
  });

  test('SR-21 Q41, Q42, Q43 and Q50 are source-mapped model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr21 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-21-Q') &&
        const <int>{41, 42, 43, 50}.contains(item.questionNumber)).toList(growable: false);
    const expectedKeys = <int,int>{41: 4, 42: 2, 43: 3, 50: 2};
    expect(sr21, hasLength(4));
    expect(sr21.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr21) {
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(9, 11));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(sr21.any((item) => item.questionNumber == 44), isFalse);
    expect(sr21.any((item) => item.questionNumber == 45), isFalse);
    expect(sr21.any((item) => item.questionNumber == 46), isFalse);
    expect(sr21.any((item) => item.questionNumber == 47), isFalse);
    expect(sr21.any((item) => item.questionNumber == 48), isFalse);
    expect(sr21.any((item) => item.questionNumber == 49), isFalse);
  });

  test('SR-21 Q44/Q45/Q48/Q51-Q55/Q60 are source-mapped review questions', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr21 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-21-Q') &&
        const <int>{44, 45, 48, 51, 52, 53, 54, 55, 60}.contains(item.questionNumber)).toList(growable: false);
    const expectedKeys = <int,int>{
      44: 1, 45: 2, 48: 1, 51: 2, 52: 1,
      53: 3, 54: 1, 55: 4, 60: 4,
    };
    expect(sr21, hasLength(9));
    expect(sr21.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr21) {
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
    for (final pending in [46, 47, 49, 56, 57, 58, 59]) {
      expect(sr21.any((item) => item.questionNumber == pending), isFalse);
    }
  });

  test('SR-6 GK Q1-Q10 are Hindi four-option model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr6 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-6-Q') &&
            item.questionNumber >= 1 &&
            item.questionNumber <= 10)
        .toList();
    const expectedKeys = <int, int>{
      1: 4, 2: 2, 3: 3, 4: 4, 5: 3,
      6: 1, 7: 2, 8: 3, 9: 2, 10: 3,
    };

    expect(sr6, hasLength(10));
    expect(sr6.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr6) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(2, 4));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-6 GK Q11-Q19 and Q21-Q24 are Hindi four-option model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr6 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-6-Q') &&
            item.questionNumber >= 11 &&
            item.questionNumber <= 24 &&
            item.questionNumber != 20)
        .toList();
    const expectedKeys = <int, int>{
      11: 2, 12: 2, 13: 1, 14: 2, 15: 4, 16: 2, 17: 2,
      18: 4, 19: 1, 21: 3, 22: 3, 23: 1, 24: 2,
    };

    expect(sr6, hasLength(13));
    expect(sr6.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr6) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(4, 8));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-6 GK Q25-Q32 and Q34-Q37 are Hindi four-option model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr6 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-6-Q') &&
            item.questionNumber >= 25 &&
            item.questionNumber <= 37 &&
            item.questionNumber != 33)
        .toList();
    const expectedKeys = <int, int>{
      25: 1, 26: 3, 27: 3, 28: 1, 29: 3, 30: 1,
      31: 2, 32: 3, 34: 3, 35: 1, 36: 4, 37: 2,
    };

    expect(sr6, hasLength(12));
    expect(sr6.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr6) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(9, 13));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-6 GK Q38-Q40 are Hindi four-option model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr6 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-6-Q') &&
            item.questionNumber >= 38 &&
            item.questionNumber <= 40)
        .toList();
    const expectedKeys = <int, int>{38: 4, 39: 4, 40: 3};

    expect(sr6, hasLength(3));
    expect(sr6.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr6) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 14);
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-6 GK Q20 and Q33 are Hindi four-option model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr6 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-6-Q') &&
            (item.questionNumber == 20 || item.questionNumber == 33))
        .toList();
    const expectedKeys = <int, int>{20: 3, 33: 2};

    expect(sr6, hasLength(2));
    expect(sr6.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr6) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-7 GK Q1-Q10 are Hindi four-option RPSC model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr7 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-7-Q') &&
            item.questionNumber >= 1 &&
            item.questionNumber <= 10)
        .toList();
    const expectedKeys = <int, int>{
      1: 3, 2: 3, 3: 3, 4: 1, 5: 1,
      6: 1, 7: 1, 8: 2, 9: 2, 10: 1,
    };

    expect(sr7, hasLength(10));
    expect(sr7.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr7) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(2, 3));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-7 GK Q11-Q20 are Hindi four-option RPSC model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr7 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-7-Q') &&
            item.questionNumber >= 11 &&
            item.questionNumber <= 20)
        .toList();
    const expectedKeys = <int, int>{
      11: 2, 12: 3, 13: 4, 14: 1, 15: 1,
      16: 3, 17: 2, 18: 2, 19: 1, 20: 2,
    };

    expect(sr7, hasLength(10));
    expect(sr7.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr7) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(4, 5));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-7 GK Q21-Q30 are Hindi four-option RPSC model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr7 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-7-Q') &&
            item.questionNumber >= 21 &&
            item.questionNumber <= 30)
        .toList();
    const expectedKeys = <int, int>{
      21: 3, 22: 4, 23: 4, 24: 3, 25: 4,
      26: 3, 27: 1, 28: 1, 29: 2, 30: 2,
    };

    expect(sr7, hasLength(10));
    expect(sr7.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr7) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(6, 7));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-7 GK Q31-Q40 are Hindi four-option RPSC model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr7 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-7-Q') &&
            item.questionNumber >= 31 &&
            item.questionNumber <= 40)
        .toList();
    const expectedKeys = <int, int>{
      31: 4, 32: 4, 33: 1, 34: 1, 35: 4,
      36: 4, 37: 2, 38: 4, 39: 4, 40: 1,
    };

    expect(sr7, hasLength(10));
    expect(sr7.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr7) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(7, 9));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(
      sr7.firstWhere((item) => item.questionNumber == 31).answerReviewFlag,
      contains('MODEL_KEY_OPTION_4_ALIGNS'),
    );
    expect(
      sr7.firstWhere((item) => item.questionNumber == 39).answerReviewFlag,
      contains('MODEL_KEY_CONFLICT'),
    );
  });


  test('SR-7 GK Q41-Q50 are Hindi four-option RPSC model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr7 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-7-Q') &&
            item.questionNumber >= 41 &&
            item.questionNumber <= 50)
        .toList();
    const expectedKeys = <int, int>{
      41: 1, 42: 1, 43: 4, 44: 2, 45: 2,
      46: 2, 47: 4, 48: 3, 49: 3, 50: 3,
    };

    expect(sr7, hasLength(10));
    expect(sr7.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr7) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(9, 12));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(
      sr7.firstWhere((item) => item.questionNumber == 43).answerReviewFlag,
      contains('TESTLINE_SECONDARY_SOURCE'),
    );
    expect(
      sr7.firstWhere((item) => item.questionNumber == 44).answerReviewFlag,
      contains('TESTLINE_SECONDARY_SOURCE'),
    );
  });


  test('SR-7 GK Q51-Q60 are Hindi four-option RPSC model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr7 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-7-Q') &&
            item.questionNumber >= 51 &&
            item.questionNumber <= 60)
        .toList();
    const expectedKeys = <int, int>{
      51: 3, 52: 1, 53: 2, 54: 4, 55: 4,
      56: 1, 57: 2, 58: 2, 59: 4, 60: 2,
    };

    expect(sr7, hasLength(10));
    expect(sr7.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr7) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(13, 14));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(
      sr7.singleWhere((item) => item.questionNumber == 55).answerReviewFlag,
      contains('UNESCO_AND_PIB'),
    );
  });


  test('SR-7 GK Q61-Q80 are Hindi four-option RPSC model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr7 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-7-Q') &&
            item.questionNumber >= 61 &&
            item.questionNumber <= 80)
        .toList();
    const expectedKeys = <int, int>{
      61: 4, 62: 2, 63: 2, 64: 1, 65: 2,
      66: 4, 67: 1, 68: 2, 69: 4, 70: 3,
      71: 4, 72: 2, 73: 1, 74: 1, 75: 2,
      76: 1, 77: 4, 78: 4, 79: 3, 80: 2,
    };

    expect(sr7, hasLength(20));
    expect(sr7.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr7) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(15, 18));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-7 GK Q81-Q100 are Hindi four-option Education Psychology review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr7 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-7-Q') &&
            item.questionNumber >= 81 &&
            item.questionNumber <= 100)
        .toList();
    const expectedKeys = <int, int>{
      81: 2, 82: 3, 83: 1, 84: 2, 85: 4,
      86: 3, 87: 2, 88: 3, 89: 3, 90: 2,
      91: 1, 92: 1, 93: 2, 94: 2, 95: 3,
      96: 3, 97: 4, 98: 3, 99: 4, 100: 1,
    };

    expect(sr7, hasLength(20));
    expect(sr7.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr7) {
      expect(item.conceptId, isNotEmpty);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(19, 23));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(
      sr7.singleWhere((item) => item.questionNumber == 83).answerReviewFlag,
      contains('TESTLINE_SECONDARY_PAGE_OPTION_2'),
    );
  });


  test('SR-10 GK Q1-Q20 are Hindi four-option official-final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr10 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-10-Q') &&
            item.questionNumber >= 1 &&
            item.questionNumber <= 20)
        .toList();
    const expectedKeys = <int, int>{
      1: 3, 2: 2, 3: 4, 4: 2, 5: 2,
      6: 4, 7: 1, 8: 1, 9: 3, 10: 3,
      11: 1, 12: 3, 13: 3, 14: 3, 15: 3,
      16: 1, 17: 4, 18: 2, 19: 3, 20: 4,
    };

    expect(sr10, hasLength(20));
    expect(sr10.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr10) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(2, 5));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });


  test('SR-10 GK Q41-Q60 imports active final-key items and excludes deleted Q55', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr10 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-10-Q') &&
            item.questionNumber >= 41 &&
            item.questionNumber <= 60)
        .toList();
    const expectedKeys = <int, int>{
      41: 3, 42: 1, 43: 3, 44: 3, 45: 2,
      46: 4, 47: 2, 48: 2, 49: 4, 50: 4,
      51: 4, 52: 1, 53: 2, 54: 3,
      56: 1, 57: 2, 58: 4, 59: 4, 60: 1,
    };
    expect(sr10, hasLength(19));
    expect(sr10.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    expect(sr10.any((item) => item.questionNumber == 55), isFalse);
    for (final item in sr10) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(10, 14));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(
      sr10.singleWhere((item) => item.questionNumber == 49).answerReviewFlag,
      contains('RAJEEVIKA_OFFICIAL_RELEASE'),
    );
    expect(
      sr10.singleWhere((item) => item.questionNumber == 47).answerReviewFlag,
      contains('HARSHITA_SWAMI'),
    );
  });


  test('SR-10 GK Q61-Q80 are Hindi four-option official-final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr10 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-10-Q') &&
            item.questionNumber >= 61 &&
            item.questionNumber <= 80)
        .toList();
    const expectedKeys = <int, int>{
      61: 1, 62: 1, 63: 1, 64: 1, 65: 1,
      66: 4, 67: 2, 68: 2, 69: 2, 70: 4,
      71: 4, 72: 4, 73: 4, 74: 3, 75: 4,
      76: 1, 77: 4, 78: 2, 79: 3, 80: 4,
    };

    expect(sr10, hasLength(20));
    expect(sr10.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr10) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(14, 18));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(
      sr10.singleWhere((item) => item.questionNumber == 64).answerReviewFlag,
      contains('PERCENTAGE_SOURCE_RECHECK'),
    );
  });


  test('SR-10 GK Q81-Q100 are Hindi four-option Education Psychology review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr10 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-10-Q') &&
            item.questionNumber >= 81 &&
            item.questionNumber <= 100)
        .toList();
    const expectedKeys = <int, int>{
      81: 4, 82: 2, 83: 4, 84: 2, 85: 3,
      86: 3, 87: 2, 88: 4, 89: 2, 90: 4,
      91: 4, 92: 1, 93: 2, 94: 3, 95: 1,
      96: 3, 97: 2, 98: 2, 99: 1, 100: 1,
    };

    expect(sr10, hasLength(20));
    expect(sr10.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr10) {
      expect(item.subject, 'Education Psychology');
      expect(item.canonicalMappingStatus, contains('EXISTING_EDUCATION_PSYCHOLOGY_CONCEPT_MAPPED'));
      expect(item.topicLookupId, item.conceptId);
      expect(item.conceptId, isNotEmpty);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(19, 23));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(
      sr10.singleWhere((item) => item.questionNumber == 91).answerReviewFlag,
      contains('PAGE_IMAGE_PROOF_REQUIRED'),
    );
  });


  test('SR-10 GK Q21-Q40 are Hindi four-option official-final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr10 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-10-Q') &&
            item.questionNumber >= 21 &&
            item.questionNumber <= 40)
        .toList();
    const expectedKeys = <int, int>{
      21: 3, 22: 4, 23: 3, 24: 4, 25: 2,
      26: 1, 27: 4, 28: 4, 29: 3, 30: 1,
      31: 4, 32: 3, 33: 4, 34: 4, 35: 3,
      36: 1, 37: 4, 38: 3, 39: 1, 40: 1,
    };

    expect(sr10, hasLength(20));
    expect(sr10.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr10) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(5, 9));
      expect(item.answerKeyStatus, 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-9 Rajasthan GK Q1-Q40 are Hindi four-option model-key candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr9 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-9-Q') && item.questionNumber <= 40).toList();
    const expected = <int>{
      1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
      21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    };
    expect(sr9, hasLength(40));
    expect(sr9.map((item) => item.questionNumber).toSet(), expected);
    expect(sr9.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr9.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr9.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr9.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr9.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr9.every((item) => item.examName == 'RPSC Junior Chemist (PHED) Examination 2025'), isTrue);
    expect(sr9.every((item) => item.pdfPage >= 2 && item.pdfPage <= 10), isTrue);
    expect(sr9.every((item) => item.answerKeyStatus == 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL'), isTrue);
    expect(sr9.singleWhere((item) => item.questionNumber == 33).modelKeyOptionNumber, 1);
    expect(sr9.singleWhere((item) => item.questionNumber == 33).answerInHindi, 'विकल्प 1 — ओमान के साथ');
    expect(sr9.every((item) => item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });

  test('SR-9 Chemistry Q41-Q50 are Hindi four-option model-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final chemistry = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-9-Q') &&
            item.questionNumber >= 41 &&
            item.questionNumber <= 50)
        .toList();
    const expectedKeys = <int, int>{
      41: 3, 42: 3, 43: 3, 44: 1, 45: 4,
      46: 1, 47: 3, 48: 4, 49: 4, 50: 4,
    };
    expect(chemistry, hasLength(10));
    expect(chemistry.map((item) => item.questionNumber).toSet(),
        expectedKeys.keys.toSet());
    expect(chemistry.every((item) => item.subject == 'General Science'), isTrue);
    expect(chemistry.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(chemistry.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(chemistry.every((item) =>
        item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(chemistry.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(chemistry.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    for (final item in chemistry) {
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, inInclusiveRange(10, 12));
      expect(item.answerKeyStatus,
          'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-8 Q1-Q40 are Hindi, four-option, final-key review-only candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-8-Q') && item.questionNumber <= 40).toList();

    expect(sr8, hasLength(40));
    expect(sr8.map((item) => item.questionNumber).toSet(), hasLength(40));
    expect(sr8.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8.every((item) => item.answerReviewFlag.isEmpty), isTrue);
    expect(sr8.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });


  test('SR-8 subject Q41-Q50 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 41 &&
            item.questionNumber <= 50)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.subject == 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग'), isTrue);
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });


  test('SR-8 subject Q51-Q60 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 51 &&
            item.questionNumber <= 60)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.subject == 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग'), isTrue);
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });


  test('SR-8 subject Q61-Q70 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 61 &&
            item.questionNumber <= 70)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.subject == 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग'), isTrue);
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });


  test('SR-8 subject Q71-Q80 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 71 &&
            item.questionNumber <= 80)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.subject == 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग'), isTrue);
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });


  test('SR-8 subject Q81-Q90 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 81 &&
            item.questionNumber <= 90)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.subject == 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग'), isTrue);
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });


  test('SR-8 subject Q91-Q100 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 91 &&
            item.questionNumber <= 100)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.subject == 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग'), isTrue);
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });


  test('SR-8 subject Q101-Q110 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 101 &&
            item.questionNumber <= 110)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
  });


  test('SR-8 subject Q111-Q120 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 111 &&
            item.questionNumber <= 120)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
    expect(
      sr8Subject.singleWhere((item) => item.questionNumber == 111).answerReviewFlag,
      contains('RPSC key option 1'),
    );
  });


  test('SR-8 subject Q121-Q130 are Hindi four-option final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr8Subject = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-8-Q') &&
            item.questionNumber >= 121 &&
            item.questionNumber <= 130)
        .toList();

    expect(sr8Subject, hasLength(10));
    expect(sr8Subject.map((item) => item.questionNumber).toSet(), hasLength(10));
    expect(sr8Subject.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(sr8Subject.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
    expect(sr8Subject.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(sr8Subject.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(sr8Subject.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'), isTrue);
    expect(sr8Subject.every((item) =>
        item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
    expect(
      sr8Subject.singleWhere((item) => item.questionNumber == 126).answerReviewFlag,
      contains('3 g/day'),
    );
  });


  test('SR-13 and SR-14 are source-located Hindi four-option key-matched candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-13-Q')).toList();
    final sr14 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-14-Q')).toList();
    expect(sr13, hasLength(98));
    expect(sr14, hasLength(100));
    expect(sr13.map((item) => item.questionNumber).toSet(), hasLength(98));
    expect(sr13.any((item) => item.questionNumber == 31 || item.questionNumber == 88), isFalse);
    expect(sr14.map((item) => item.questionNumber).toSet(), hasLength(100));
    for (final group in <List<LocalPreviousPaperCandidate>>[sr13, sr14]) {
      expect(group.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
      expect(group.every((item) => item.optionsHindi.length == 4), isTrue);
      expect(group.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
      expect(group.every((item) => item.modelKeyOptionNumber >= 1 && item.modelKeyOptionNumber <= 4), isTrue);
      expect(group.every((item) => item.answerInHindi.isNotEmpty), isTrue);
      expect(group.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
      expect(group.every((item) => item.pdfPage >= 2 && item.pdfPage <= 32), isTrue);
      expect(group.every((item) => item.sourceReference.isNotEmpty), isTrue);
      expect(group.every((item) => item.reviewStatus == 'NEEDS_REVIEW' &&
          item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
          item.liveDatabaseWrite == false), isTrue);
    }
    expect(sr13.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03'), isTrue);
    expect(sr14.every((item) => item.answerKeyStatus == 'RPSC_MODEL_ANSWER_KEY_2026-07-30'), isTrue);
    expect(sr13.singleWhere((item) => item.questionNumber == 19).answerReviewFlag, isEmpty);
    expect(sr13.singleWhere((item) => item.questionNumber == 19).answerReviewStatus,
        contains('GOVT_ECONOMIC_REVIEW_MATCHED'));
    expect(sr13.singleWhere((item) => item.questionNumber == 41).answerReviewFlag, isEmpty);
    expect(sr13.singleWhere((item) => item.questionNumber == 41).answerReviewStatus,
        contains('GOVT_ECONOMIC_REVIEW_MATCHED'));
    expect(sr14.singleWhere((item) => item.questionNumber == 90).answerReviewFlag, isEmpty);
    expect(sr14.singleWhere((item) => item.questionNumber == 90).answerReviewStatus,
        contains('GOVT_TOURISM_REFERENCE_MATCHED'));
    expect(sr13.singleWhere((item) => item.questionNumber == 21).topic, contains('संविधान'));
    expect(sr13.singleWhere((item) => item.questionNumber == 25).subject, 'राजस्थान राजव्यवस्था एवं प्रशासन');
    expect(sr14.singleWhere((item) => item.questionNumber == 49).subject, 'भारत सामान्य अध्ययन');
    expect(sr14.singleWhere((item) => item.questionNumber == 54).subject, 'शैक्षिक मनोविज्ञान');
    expect(sr14.singleWhere((item) => item.questionNumber == 90).topic, contains('मेले'));

    // SR-13: route each question to its actual canonical topic/subtopic.
    final sr13Q14 = sr13.singleWhere((item) => item.questionNumber == 14);
    expect(sr13Q14.conceptId, 'catalog.rajasthan_economy_minerals_and_industry_cement_industry');
    expect(sr13Q14.subtopic, 'सीमेंट उद्योग');
    final sr13Q16 = sr13.singleWhere((item) => item.questionNumber == 16);
    expect(sr13Q16.topic, 'भारत की राजव्यवस्था एवं संविधान');
    expect(sr13Q16.subtopic, 'संविधान एवं संवैधानिक प्रावधान');
    final sr13Q36 = sr13.singleWhere((item) => item.questionNumber == 36);
    expect(sr13Q36.subtopic, 'औद्योगिक नीतियाँ, MSME एवं क्लस्टर');
    final sr13Q42 = sr13.singleWhere((item) => item.questionNumber == 42);
    expect(sr13Q42.topic, 'व्यापार एवं वाणिज्य');
    expect(sr13Q42.subtopic, 'राजस्थान की प्रमुख निर्यात वस्तुएँ');
    final sr13Q46 = sr13.singleWhere((item) => item.questionNumber == 46);
    expect(sr13Q46.conceptId, 'catalog.indian_science_physical_chemical');
    final sr13Q57 = sr13.singleWhere((item) => item.questionNumber == 57);
    expect(sr13Q57.conceptId, 'catalog.indian_science_biology_health');
    final sr13Q66 = sr13.singleWhere((item) => item.questionNumber == 66);
    expect(sr13Q66.subtopic, 'लोक वित्त की मूल बातें');
    final sr13Q70 = sr13.singleWhere((item) => item.questionNumber == 70);
    expect(sr13Q70.subtopic, 'राज्य वित्त आयोग');
    final sr13Q78 = sr13.singleWhere((item) => item.questionNumber == 78);
    expect(sr13Q78.conceptId,
        'catalog.rajasthan_economy_agriculture_and_livestock_land_classification_and_revenue');
    final sr13Q82 = sr13.singleWhere((item) => item.questionNumber == 82);
    expect(sr13Q82.subtopic, 'राजस्थान के इतिहासकार एवं ऐतिहासिक ग्रंथ');

    // SR-14: correct government, economy, environment and medieval-history lanes.
    final sr14Q4 = sr14.singleWhere((item) => item.questionNumber == 4);
    expect(sr14Q4.subtopic, 'महिला एवं बाल आयोग');
    final sr14Q9 = sr14.singleWhere((item) => item.questionNumber == 9);
    expect(sr14Q9.subtopic, 'राजस्थान उच्च न्यायालय');
    final sr14Q10 = sr14.singleWhere((item) => item.questionNumber == 10);
    expect(sr14Q10.topic, 'प्रशासन एवं कानून');
    final sr14Q11 = sr14.singleWhere((item) => item.questionNumber == 11);
    expect(sr14Q11.subtopic, 'राजस्थान के इतिहासकार एवं ऐतिहासिक ग्रंथ');
    final sr14Q14 = sr14.singleWhere((item) => item.questionNumber == 14);
    expect(sr14Q14.subtopic, 'नगरीय विकास एवं आवासन');
    final sr14Q15 = sr14.singleWhere((item) => item.questionNumber == 15);
    expect(sr14Q15.subtopic, 'मुख्यमंत्री एवं मंत्रिपरिषद');
    expect(sr14.singleWhere((item) => item.questionNumber == 68).subtopic, 'पशुपालन');
    expect(sr14.singleWhere((item) => item.questionNumber == 74).subtopic, 'पशुपालन');
    expect(sr14.singleWhere((item) => item.questionNumber == 76).subtopic, 'प्राकृतिक वनस्पति');
    expect(sr14.singleWhere((item) => item.questionNumber == 78).subtopic,
        'प्रारंभिक मुस्लिम आक्रमण एवं प्रतिरोध');
    final sr14Q80 = sr14.singleWhere((item) => item.questionNumber == 80);
    expect(sr14Q80.conceptId, 'catalog.rajasthan_history_medieval_rajasthan_marwar');
    expect(sr14Q80.relatedConceptIds,
        contains('catalog.rajasthan_history_medieval_rajasthan_mewar'));
    expect(sr14Q80.relatedTopics.single.label, 'मेवाड़');
    final mewarRows = await LocalPreviousPaperCandidates.loadForConcept(
      'catalog.rajasthan_history_medieval_rajasthan_mewar',
    );
    expect(mewarRows.any((item) => item.candidateId == sr14Q80.candidateId), isTrue);

    final sr11 = items.singleWhere((item) => item.candidateId == 'GK20DEC26-SR-11-Q007');
    expect(sr11.subject, 'भारत सामान्य अध्ययन');
    expect(sr11.topic, 'विज्ञान एवं प्रौद्योगिकी');
  });


  test('SR-16 to SR-18 are source-located Hindi four-option model-key candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();

    final rowssr16 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-16-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(rowssr16, hasLength(40));
    expect(rowssr16.map((item) => item.questionNumber).toSet(), hasLength(40));
    expect(rowssr16.map((item) => item.modelKeyOptionNumber).toList(), [2, 2, 4, 1, 3, 3, 3, 1, 4, 4, 4, 2, 2, 4, 3, 4, 3, 2, 3, 3, 3, 2, 2, 3, 1, 4, 3, 4, 2, 2, 1, 4, 4, 4, 3, 2, 2, 2, 2, 3]);
    expect(rowssr16.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(rowssr16.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(rowssr16.every((item) => item.optionsHindi.every((o) => o.text.isNotEmpty)), isTrue);
    expect(rowssr16.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(rowssr16.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(rowssr16.every((item) => item.pdfPage >= 2 && item.pdfPage <= 31), isTrue);
    expect(rowssr16.every((item) => item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);

    final rowssr17 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-17-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(rowssr17, hasLength(100));
    expect(rowssr17.map((item) => item.questionNumber).toSet(), hasLength(100));
    expect(rowssr17.map((item) => item.modelKeyOptionNumber).toList(), [4, 3, 2, 1, 1, 1, 3, 2, 2, 1, 3, 2, 2, 1, 3, 1, 1, 4, 2, 3, 1, 4, 1, 1, 4, 2, 2, 4, 4, 3, 2, 2, 1, 3, 1, 2, 2, 1, 3, 2, 3, 2, 3, 3, 4, 1, 4, 3, 3, 1, 4, 3, 2, 1, 3, 3, 3, 3, 2, 1, 2, 1, 1, 4, 4, 2, 1, 3, 1, 2, 4, 1, 2, 2, 2, 3, 1, 2, 2, 1, 2, 4, 4, 2, 1, 3, 1, 2, 3, 4, 2, 1, 3, 3, 1, 3, 2, 1, 1, 2]);
    expect(rowssr17.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(rowssr17.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(rowssr17.every((item) => item.optionsHindi.every((o) => o.text.isNotEmpty)), isTrue);
    expect(rowssr17.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(rowssr17.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(rowssr17.every((item) => item.pdfPage >= 2 && item.pdfPage <= 31), isTrue);
    expect(rowssr17.every((item) => item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);

    final rowssr18 = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-18-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(rowssr18, hasLength(100));
    expect(rowssr18.map((item) => item.questionNumber).toSet(), hasLength(100));
    expect(rowssr18.map((item) => item.modelKeyOptionNumber).toList(), [1, 4, 3, 3, 3, 2, 3, 3, 1, 4, 4, 2, 2, 2, 1, 4, 4, 1, 2, 1, 3, 2, 3, 2, 2, 3, 3, 1, 1, 3, 1, 1, 4, 2, 1, 4, 4, 3, 1, 2, 1, 3, 1, 3, 4, 3, 4, 4, 4, 1, 4, 1, 2, 2, 3, 3, 2, 4, 3, 1, 2, 4, 2, 2, 2, 4, 1, 1, 3, 1, 3, 2, 3, 4, 3, 2, 4, 3, 2, 1, 1, 3, 3, 3, 4, 2, 4, 2, 4, 2, 4, 2, 1, 4, 2, 2, 2, 4, 3, 2]);
    expect(rowssr18.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(rowssr18.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(rowssr18.every((item) => item.optionsHindi.every((o) => o.text.isNotEmpty)), isTrue);
    expect(rowssr18.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(rowssr18.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(rowssr18.every((item) => item.pdfPage >= 2 && item.pdfPage <= 31), isTrue);
    expect(rowssr18.every((item) => item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
    final sr16to18 = <LocalPreviousPaperCandidate>[
      ...rowssr16,
      ...rowssr17,
      ...rowssr18,
    ];
    expect(sr16to18, hasLength(240));
    expect(sr16to18.every((item) => item.topic.isNotEmpty && item.subtopic.isNotEmpty), isTrue);
    expect(
      sr16to18.every((item) => item.subtopic != 'सामान्य अध्ययन — अन्य'),
      isTrue,
      reason: 'SR-16 to SR-18 candidates should use specific topic/subtopic mappings.',
    );
    expect(
      sr16to18.every((item) =>
          !((item.explanationHindi ?? '').contains('है। है।') ||
            (item.explanationHindi ?? '').contains('हैं। है।'))),
      isTrue,
      reason: 'Hindi answer explanations must not repeat the copula.',
    );
  });

  test('SR-19, SR-20, SR-22 to SR-25 are source-linked Hindi four-option review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();

    final sr19 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-19-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(sr19, hasLength(100));
    expect(sr19.map((item) => item.questionNumber).toSet(), hasLength(100));
    expect(sr19.every((item) => item.questionTextHindi.isNotEmpty && item.optionsHindi.length == 4 &&
        item.answerInHindi.isNotEmpty && item.explanationHindi?.isNotEmpty == true &&
        item.topic.isNotEmpty && item.subtopic.isNotEmpty && item.pdfPage >= 2 &&
        item.reviewStatus == 'NEEDS_REVIEW' && !item.liveDatabaseWrite), isTrue);

    final sr20 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-20-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(sr20, hasLength(148));
    expect(sr20.map((item) => item.questionNumber).toSet(), hasLength(148));
    expect(sr20.every((item) => item.questionTextHindi.isNotEmpty && item.optionsHindi.length == 4 &&
        item.answerInHindi.isNotEmpty && item.explanationHindi?.isNotEmpty == true &&
        item.topic.isNotEmpty && item.subtopic.isNotEmpty && item.pdfPage >= 2 &&
        item.reviewStatus == 'NEEDS_REVIEW' && !item.liveDatabaseWrite), isTrue);

    final sr22 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-22-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(sr22, hasLength(98));
    expect(sr22.map((item) => item.questionNumber).toSet(), hasLength(98));
    expect(sr22.every((item) => item.questionTextHindi.isNotEmpty && item.optionsHindi.length == 4 &&
        item.answerInHindi.isNotEmpty && item.explanationHindi?.isNotEmpty == true &&
        item.topic.isNotEmpty && item.subtopic.isNotEmpty && item.pdfPage >= 2 &&
        item.reviewStatus == 'NEEDS_REVIEW' && !item.liveDatabaseWrite), isTrue);

    final sr23 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-23-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(sr23, hasLength(149));
    expect(sr23.map((item) => item.questionNumber).toSet(), hasLength(149));
    expect(sr23.every((item) => item.questionTextHindi.isNotEmpty && item.optionsHindi.length == 4 &&
        item.answerInHindi.isNotEmpty && item.explanationHindi?.isNotEmpty == true &&
        item.topic.isNotEmpty && item.subtopic.isNotEmpty && item.pdfPage >= 2 &&
        item.reviewStatus == 'NEEDS_REVIEW' && !item.liveDatabaseWrite), isTrue);

    final sr24 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-24-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(sr24, hasLength(150));
    expect(sr24.map((item) => item.questionNumber).toSet(), hasLength(150));
    expect(sr24.every((item) => item.questionTextHindi.isNotEmpty && item.optionsHindi.length == 4 &&
        item.answerInHindi.isNotEmpty && item.explanationHindi?.isNotEmpty == true &&
        item.topic.isNotEmpty && item.subtopic.isNotEmpty && item.pdfPage >= 2 &&
        item.reviewStatus == 'NEEDS_REVIEW' && !item.liveDatabaseWrite), isTrue);

    final sr25 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-25-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(sr25, hasLength(150));
    expect(sr25.map((item) => item.questionNumber).toSet(), hasLength(150));
    expect(sr25.every((item) => item.questionTextHindi.isNotEmpty && item.optionsHindi.length == 4 &&
        item.answerInHindi.isNotEmpty && item.explanationHindi?.isNotEmpty == true &&
        item.topic.isNotEmpty && item.subtopic.isNotEmpty && item.pdfPage >= 2 &&
        item.reviewStatus == 'NEEDS_REVIEW' && !item.liveDatabaseWrite), isTrue);
  });

  test('English-section candidates preserve original English questions and all options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final english = items.where((item) => item.originalQuestionTextEnglish != null).toList();

    expect(english, hasLength(2454));
    expect(english.every((item) => item.optionsHindi.every((option) =>
        option.originalEnglishText != null)), isTrue);
    expect(english.every((item) => item.answerInHindi.isNotEmpty), isTrue);
  });


  test('SR-11, SR-12 and SR-15 common GK Q1-Q40 load as source-linked Hindi candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    for (final source in const <String>[
      'SR-11',
      'SR-12',
      'SR-15',
    ]) {
      final rows = items
          .where((item) => item.candidateId.startsWith('GK20DEC26-$source-Q'))
          .toList();
      expect(rows, hasLength(40), reason: source);
      expect(rows.map((item) => item.questionNumber).toSet(), hasLength(40));
      expect(rows.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
      expect(rows.every((item) => item.optionsHindi.length == 4), isTrue);
      expect(rows.every((item) =>
          item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
      expect(rows.every((item) => item.answerInHindi.isNotEmpty), isTrue);
      expect(rows.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
      expect(rows.every((item) =>
          item.answerKeyStatus == 'RPSC_FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING_2026-10-28'), isTrue);
      expect(rows.every((item) => item.answerKeyLabel.contains('mapping pending')), isTrue);
      expect(rows.every((item) =>
          item.reviewStatus == 'NEEDS_REVIEW' &&
          item.previousYearPaperLane ==
              'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
          item.liveDatabaseWrite == false), isTrue);
    }
  });

  test('legacy question bank has no unrelated cenotaph and chhatri assignments', () async {
    const chhatriConcept =
        'catalog.rajasthan_art_and_culture_architecture_and_heritage_cenotaphs_and_chhatris';
    final items = await LocalPreviousPaperCandidates.loadForConcept(chhatriConcept);
    expect(items.where((item) => item.candidateId.startsWith('RPSC-')), isEmpty);
  });

  test('related concept mapping exposes one PYQ in both applicable topics', () async {
    const primary =
        'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_traditional_dress_and_ornaments';
    const related =
        'catalog.rajasthan_art_and_culture_social_life_ornaments_and_crafts';

    final mainItems = await LocalPreviousPaperCandidates.loadForConcept(primary);
    final relatedItems = await LocalPreviousPaperCandidates.loadForConcept(related);

    expect(mainItems.any((item) => item.questionNumber == 1), isTrue);
    expect(relatedItems.any((item) => item.questionNumber == 1), isTrue);
  });

  test('topic filter finds the JLO/Senior Teacher candidates assigned to Rathore history', () async {
    const concept = 'catalog.rajasthan_history_major_dynasties_rathore';

    final items = await LocalPreviousPaperCandidates.loadForConcept(concept);

    expect(items.any((item) =>
        item.conceptId == concept && item.subtopic == 'Rathore'), isTrue);
    expect(items.every((item) =>
        item.conceptId == concept || item.relatedConceptIds.contains(concept)), isTrue);
  });

  test('SR-9 Chemistry Q51-Q60 imports eight Hindi review candidates and withholds Q53/Q57', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final chemistry = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-9-Q') &&
            item.questionNumber >= 51 &&
            item.questionNumber <= 60)
        .toList();
    const expectedKeys = <int, int>{
      51: 3, 52: 2, 54: 1, 55: 2, 56: 4, 58: 1, 59: 3, 60: 1,
    };
    expect(chemistry, hasLength(8));
    expect(chemistry.map((item) => item.questionNumber).toSet(),
        expectedKeys.keys.toSet());
    expect(chemistry.every((item) => item.subject == 'General Science'), isTrue);
    expect(chemistry.every((item) => item.topic == 'Chemistry'), isTrue);
    for (final item in chemistry) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi?.isNotEmpty, isTrue);
      expect(item.pdfPage, inInclusiveRange(12, 14));
      expect(item.answerKeyStatus,
          'OFFICIAL_RPSC_MODEL_KEY_LISTED_OPTION_NOT_MATCHED_FINAL_KEY_NOT_LOCATED');
      expect(item.answerReviewFlag,
          contains('OFFICIAL_RPSC_MODEL_KEY_OPTION_NOT_MATCHED'));
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(chemistry.any((item) => item.questionNumber == 53), isFalse);
    expect(chemistry.any((item) => item.questionNumber == 57), isFalse);
  });

  test('SR-11, SR-12 and SR-15 GK Q9 option 3 matches the original page transcription', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    for (final source in const <String>['SR-11', 'SR-12', 'SR-15']) {
      final item = items.singleWhere(
        (candidate) => candidate.candidateId == 'GK20DEC26-$source-Q009',
      );
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi[2].text, 'जूतियां');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-11/12/15 common GK Q11-Q20 text matches original-page transcription', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    for (final source in const <String>['SR-11', 'SR-12', 'SR-15']) {
      final q11 = items.singleWhere(
        (item) => item.candidateId == 'GK20DEC26-$source-Q011',
      );
      expect(q11.questionTextHindi, contains('कन्दौरा'));

      final q13 = items.singleWhere(
        (item) => item.candidateId == 'GK20DEC26-$source-Q013',
      );
      expect(
        q13.optionsHindi.map((option) => option.text).toList(),
        <String>['खेतों', 'बस्तियां', 'जाड़या', 'केलड़ी'],
      );
      expect(q13.answerInHindi, 'विकल्प 2 — बस्तियां');

      final q14 = items.singleWhere(
        (item) => item.candidateId == 'GK20DEC26-$source-Q014',
      );
      expect(q14.questionTextHindi, startsWith('भील जनजाति द्वारा किए जाने वाले'));

      final q15 = items.singleWhere(
        (item) => item.candidateId == 'GK20DEC26-$source-Q015',
      );
      expect(q15.questionTextHindi, endsWith('मानी जाती है?'));
      expect(q15.optionsHindi[3].text, 'लौहार');

      for (final item in <LocalPreviousPaperCandidate>[q11, q13, q14, q15]) {
        expect(item.reviewStatus, 'NEEDS_REVIEW');
        expect(
          item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
        );
        expect(item.liveDatabaseWrite, isFalse);
      }
    }
  });

  test('SR-11 GK Q1-Q20 option numbers match the official final answer key', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr11 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-11-Q') &&
            item.questionNumber >= 1 &&
            item.questionNumber <= 20)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[
      1, 1, 2, 1, 2, 2, 1, 3, 4, 1,
      2, 2, 2, 3, 1, 2, 3, 1, 2, 1,
    ];

    expect(sr11, hasLength(20));
    expect(
      sr11.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    expect(sr11.every((item) => item.reviewStatus == 'NEEDS_REVIEW'), isTrue);
    expect(
      sr11.every((item) =>
          item.previousYearPaperLane ==
              'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
          item.liveDatabaseWrite == false),
      isTrue,
    );
  });

  test('SR-11/12/15 common GK Q21-Q30 matches original-page Hindi spellings', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    for (final source in const <String>['SR-11', 'SR-12', 'SR-15']) {
      final q26 = items.singleWhere(
        (item) => item.candidateId == 'GK20DEC26-$source-Q026',
      );
      expect(q26.questionTextHindi, contains('C. सिरवसा'));

      final q29 = items.singleWhere(
        (item) => item.candidateId == 'GK20DEC26-$source-Q029',
      );
      expect(
        q29.optionsHindi[2].text,
        'तलवाड़ा (झील) – बीकानेर (जिला)',
      );
      expect(
        q29.answerInHindi,
        'विकल्प 3 — तलवाड़ा (झील) – बीकानेर (जिला)',
      );

      final q30 = items.singleWhere(
        (item) => item.candidateId == 'GK20DEC26-$source-Q030',
      );
      expect(q30.optionsHindi[0].text, 'माजय');
      expect(q30.answerInHindi, 'विकल्प 1 — माजय (Mazam)');
      expect(q30.explanationHindi, contains('Mazam'));

      for (final item in <LocalPreviousPaperCandidate>[q26, q29, q30]) {
        expect(item.reviewStatus, 'NEEDS_REVIEW');
        expect(
          item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
        );
        expect(item.liveDatabaseWrite, isFalse);
      }
    }
  });

  test('SR-11 GK Q21-Q30 option numbers match the official final answer key', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr11 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-11-Q') &&
            item.questionNumber >= 21 &&
            item.questionNumber <= 30)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[4, 2, 3, 4, 3, 2, 2, 1, 3, 1];

    expect(sr11, hasLength(10));
    expect(
      sr11.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    expect(sr11.every((item) => item.reviewStatus == 'NEEDS_REVIEW'), isTrue);
    expect(
      sr11.every((item) =>
          item.previousYearPaperLane ==
              'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
          item.liveDatabaseWrite == false),
      isTrue,
    );
  });

  test('SR-11/12/15 GK Q31 keeps the shaded Rajasthan map available offline', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    for (final source in const <String>['SR-11', 'SR-12', 'SR-15']) {
      final item = items.singleWhere(
        (candidate) => candidate.candidateId == 'GK20DEC26-$source-Q031',
      );
      expect(
        item.questionTextHindi,
        'ऊपर दिए गए मानचित्र में छायांकित क्षेत्र में कौन सी जलवायु मिलती है?',
      );
      expect(
        item.questionImageAsset,
        'assets/question_bank/illustrations/sr11_q31_rajasthan_climate_zone.webp',
      );
      expect(
        item.optionsHindi.map((option) => option.text).toList(),
        <String>['उप आर्द्र', 'अति आर्द्र', 'आर्द्र', 'अर्द्ध शुष्क'],
      );
      expect(item.modelKeyOptionNumber, 1);
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-11/12/15 GK Q38 source option says Ganganagar, not Shri Ganganagar', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    for (final source in const <String>['SR-11', 'SR-12', 'SR-15']) {
      final item = items.singleWhere(
        (candidate) => candidate.candidateId == 'GK20DEC26-$source-Q038',
      );
      expect(
        item.optionsHindi[3].text,
        'गंगानगर (अधिकतम) – डूँगरपुर (न्यूनतम)',
      );
      expect(
        item.answerInHindi,
        'विकल्प 4 — गंगानगर (अधिकतम) – डूँगरपुर (न्यूनतम)',
      );
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-11 GK Q31-Q40 option numbers match the official final answer key', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr11 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-11-Q') &&
            item.questionNumber >= 31 &&
            item.questionNumber <= 40)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[1, 4, 3, 1, 1, 2, 2, 4, 3, 4];

    expect(sr11, hasLength(10));
    expect(
      sr11.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    expect(sr11.every((item) => item.reviewStatus == 'NEEDS_REVIEW'), isTrue);
    expect(
      sr11.every((item) =>
          item.previousYearPaperLane ==
              'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
          item.liveDatabaseWrite == false),
      isTrue,
    );
  });

  test('SR-13 GK Q1-Q10 source spelling and RPSC official final key match', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 1 &&
            item.questionNumber <= 10)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[1, 3, 1, 2, 3, 2, 1, 3, 3, 4];

    expect(sr13, hasLength(10));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    final q10 = sr13.singleWhere((item) => item.questionNumber == 10);
    expect(q10.questionTextHindi, contains('B. कालितीर'));
    expect(q10.questionTextHindi, isNot(contains('B. कालीतीर')));
    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q11-Q20 negative values and RPSC final-key mapping match', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 11 &&
            item.questionNumber <= 20)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[2, 1, 4, 1, 4, 1, 4, 2, 4, 3];

    expect(sr13, hasLength(10));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    final q12 = sr13.singleWhere((item) => item.questionNumber == 12);
    expect(
      q12.optionsHindi.map((option) => option.text).toList(),
      <String>['-1.66', '2.91', '-2.09', '1.93'],
    );
    expect(q12.answerInHindi, 'विकल्प 1 — -1.66');
    expect(q12.explanationHindi, contains('-1.66'));
    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q21-Q30 option numbers match the official final answer key', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 21 &&
            item.questionNumber <= 30)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[3, 1, 2, 3, 1, 2, 1, 4, 3, 1];

    expect(sr13, hasLength(10));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q32-Q40 (after deleted Q31) matches source key order', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 32 &&
            item.questionNumber <= 40)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[1, 3, 3, 1, 2, 2, 1, 4, 3];

    expect(sr13, hasLength(9));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    expect(
      items.any((item) => item.candidateId == 'GK20DEC26-SR-13-Q031'),
      isFalse,
    );
    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q41-Q50 matches RPSC final key and Q43 UNESCO explanation', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 41 &&
            item.questionNumber <= 50)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[4, 3, 3, 4, 1, 1, 2, 2, 4, 2];

    expect(sr13, hasLength(10));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    final q43 = sr13.singleWhere((item) => item.questionNumber == 43);
    expect(q43.answerInHindi, 'विकल्प 3 — केवल (A), (C) और (D) सही हैं।');
    expect(q43.explanationHindi, contains('कुम्भलगढ़ और जैसलमेर'));
    expect(q43.explanationHindi, contains('जंतर-मंतर'));
    expect(
      q43.explanationHindi,
      isNot(contains('official key ने केवल (A) और (C) माना है')),
    );
    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q51-Q60 matches RPSC key and Q54 source spelling', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 51 &&
            item.questionNumber <= 60)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[1, 4, 3, 1, 2, 3, 1, 1, 4, 2];

    expect(sr13, hasLength(10));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    final q54 = sr13.singleWhere((item) => item.questionNumber == 54);
    expect(q54.questionTextHindi, contains('में दीर्घकालिक शोथ'));
    expect(q54.optionsHindi[0].text, 'वुचेरेरिया बैंक्रॉफ्टाई');
    expect(q54.answerInHindi, 'विकल्प 1 — वुचेरेरिया बैंक्रॉफ्टाई');
    expect(q54.explanationHindi, contains('दीर्घकालिक सूजन'));
    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q61-Q70 final key and corrected Q66/Q69 explanations', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 61 &&
            item.questionNumber <= 70)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[3, 1, 3, 4, 1, 2, 1, 1, 4, 1];

    expect(sr13, hasLength(10));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    final q66 = sr13.singleWhere((item) => item.questionNumber == 66);
    expect(q66.answerInHindi, 'विकल्प 2 — 12.02%');
    expect(q66.explanationHindi, contains('12.02%'));
    expect(q66.explanationHindi, isNot(contains('10.02%')));

    final q69 = sr13.singleWhere((item) => item.questionNumber == 69);
    expect(q69.answerInHindi, 'विकल्प 4 — रेनू यादव को');
    expect(q69.explanationHindi, contains('रेनू यादव'));
    expect(q69.explanationHindi, contains('अंडर-15'));
    expect(q69.explanationHindi, isNot(contains('हेड कोच — दीपाली शर्मा')));

    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q71-Q80 key sequence and Q73 award organizer explanation match', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 71 &&
            item.questionNumber <= 80)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[3, 3, 2, 1, 4, 1, 2, 2, 4, 3];

    expect(sr13, hasLength(10));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    final q73 = sr13.singleWhere((item) => item.questionNumber == 73);
    expect(q73.answerInHindi, 'विकल्प 2 — आई क्रिएटिव माइंड्स');
    expect(q73.explanationHindi, contains('आई क्रिएटिव माइंड्स'));
    expect(q73.explanationHindi, isNot(contains('माय क्रिएटिव वर्ल्ड समूह')));

    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q81-Q90 source block excludes deleted Q88 and matches final key', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-13-Q') &&
            item.questionNumber >= 81 &&
            item.questionNumber <= 90)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[4, 1, 2, 3, 3, 1, 1, 1, 3];

    expect(sr13, hasLength(9));
    expect(
      sr13.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    expect(
      items.any((item) => item.candidateId == 'GK20DEC26-SR-13-Q088'),
      isFalse,
    );
    for (final item in sr13) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-13 GK Q91-Q100 matches RPSC final key and closes all 98 active candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-13-Q'))
        .toList();
    final lastBlock = sr13
        .where((item) => item.questionNumber >= 91 && item.questionNumber <= 100)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const officialKey = <int>[1, 3, 2, 1, 4, 4, 2, 3, 3, 3];

    expect(sr13, hasLength(98));
    expect(lastBlock, hasLength(10));
    expect(
      lastBlock.map((item) => item.modelKeyOptionNumber).toList(),
      officialKey,
    );
    expect(
      sr13.any((item) =>
          item.candidateId == 'GK20DEC26-SR-13-Q031' ||
          item.candidateId == 'GK20DEC26-SR-13-Q088'),
      isFalse,
    );
    for (final item in lastBlock) {
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-14 GK Q1-Q10 matches the official RPSC MODEL key only', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr14 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-14-Q') &&
            item.questionNumber >= 1 &&
            item.questionNumber <= 10)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const modelKey = <int>[2, 3, 4, 2, 1, 1, 3, 2, 1, 2];

    expect(sr14, hasLength(10));
    expect(
      sr14.map((item) => item.modelKeyOptionNumber).toList(),
      modelKey,
    );
    for (final item in sr14) {
      expect(item.answerKeyStatus, 'RPSC_MODEL_ANSWER_KEY_2026-07-30');
      expect(
        item.answerReviewStatus,
        'RPSC_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_PENDING; INDEPENDENT_REVIEW_PENDING',
      );
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }

    final q5 = sr14.singleWhere((item) => item.questionNumber == 5);
    expect(q5.explanationHindi, contains('धारा 98'));
    expect(q5.explanationHindi, contains('5120373'));

    final q6 = sr14.singleWhere((item) => item.questionNumber == 6);
    expect(q6.explanationHindi, contains('स्वतंत्र प्राथमिक'));
    expect(q6.explanationHindi, contains('लंबित'));

    final q7 = sr14.singleWhere((item) => item.questionNumber == 7);
    expect(q7.explanationHindi, contains('1dir3-2026.pdf'));

    final q10 = sr14.singleWhere((item) => item.questionNumber == 10);
    expect(q10.explanationHindi, contains('d3gjs_NL4zY'));
    expect(q10.explanationHindi, contains('28 अप्रैल 2026'));
    expect(q10.explanationHindi, isNot(contains('11 मई 2026 को लॉन्च')));
  });

  test('SR-14 GK Q11-Q20 matches RPSC MODEL key and evidence caveats', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr14 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-14-Q') &&
            item.questionNumber >= 11 &&
            item.questionNumber <= 20)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const modelKey = <int>[1, 4, 3, 2, 3, 1, 4, 2, 1, 3];

    expect(sr14, hasLength(10));
    expect(
      sr14.map((item) => item.modelKeyOptionNumber).toList(),
      modelKey,
    );
    for (final item in sr14) {
      expect(item.answerKeyStatus, 'RPSC_MODEL_ANSWER_KEY_2026-07-30');
      expect(
        item.answerReviewStatus,
        'RPSC_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_PENDING; INDEPENDENT_REVIEW_PENDING',
      );
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }

    final q11 = sr14.singleWhere((item) => item.questionNumber == 11);
    expect(q11.explanationHindi, contains('स्वतंत्र प्राथमिक पुष्टि लंबित'));

    final q12 = sr14.singleWhere((item) => item.questionNumber == 12);
    expect(q12.answerInHindi, contains('पुरुषों की खो-खो टीम'));
    expect(q12.explanationHindi, contains('दोनों खो-खो टीमों ने रनर-अप ट्रॉफी'));
    expect(q12.explanationHindi, contains('2415672174RDjalore-11may2026.pdf'));

    final q13 = sr14.singleWhere((item) => item.questionNumber == 13);
    expect(q13.explanationHindi, contains('21–19, 21–16'));
    expect(q13.explanationHindi, contains('130809666.cms'));

    final q14 = sr14.singleWhere((item) => item.questionNumber == 14);
    expect(q14.explanationHindi, contains('स्वतंत्र रूप से प्राप्त/मिलान नहीं'));
    expect(q14.explanationHindi, contains('StateBudgetAll.aspx'));

    final q15 = sr14.singleWhere((item) => item.questionNumber == 15);
    expect(q15.explanationHindi, contains('स्वतंत्र प्राथमिक पुष्टि लंबित'));

    final q17 = sr14.singleWhere((item) => item.questionNumber == 17);
    expect(q17.explanationHindi, contains('11 indicators'));
    expect(q17.explanationHindi, contains('तीसरे स्थान'));
    expect(q17.explanationHindi, contains('21 indicators नहीं'));

    final q18 = sr14.singleWhere((item) => item.questionNumber == 18);
    expect(q18.explanationHindi, contains('एड्रियाटिक सागर'));
    expect(q18.explanationHindi, contains('rmets.org'));

    final q20 = sr14.singleWhere((item) => item.questionNumber == 20);
    expect(q20.explanationHindi, contains('84,696 हजार'));
    expect(q20.explanationHindi, contains('un.org'));
  });

  test('SR-14 GK Q21-Q30 matches RPSC MODEL key and verified economic/environment facts', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr14 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-14-Q') &&
            item.questionNumber >= 21 &&
            item.questionNumber <= 30)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const modelKey = <int>[2, 4, 1, 3, 2, 4, 2, 2, 4, 2];

    expect(sr14, hasLength(10));
    expect(
      sr14.map((item) => item.modelKeyOptionNumber).toList(),
      modelKey,
    );

    for (final item in sr14) {
      expect(item.answerKeyStatus, 'RPSC_MODEL_ANSWER_KEY_2026-07-30');
      expect(
        item.answerReviewStatus,
        'RPSC_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_PENDING; INDEPENDENT_REVIEW_PENDING',
      );
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }

    final q21 = sr14.singleWhere((item) => item.questionNumber == 21);
    expect(q21.explanationHindi, contains('2.1 बिलियन टन'));
    expect(q21.explanationHindi, contains('unep.org'));

    final q24 = sr14.singleWhere((item) => item.questionNumber == 24);
    expect(q24.explanationHindi, contains('27 सितम्बर 2025'));
    expect(q24.explanationHindi, contains('13'));
    expect(q24.explanationHindi, contains('unesco.org'));

    final q26 = sr14.singleWhere((item) => item.questionNumber == 26);
    expect(q26.explanationHindi, contains('Price Support Scheme (PSS)'));
    expect(q26.explanationHindi, contains('Price Deficit Payment Scheme (PDPS)'));
    expect(q26.explanationHindi, contains('Market Intervention Scheme (MIS)'));
    expect(q26.explanationHindi, contains('Price Stabilisation Fund (PSF)'));

    final q27 = sr14.singleWhere((item) => item.questionNumber == 27);
    expect(q27.explanationHindi, contains('48.58%'));
    expect(q27.explanationHindi, contains('31.1%'));
    expect(q27.explanationHindi, isNot(contains('30 प्रतिशत निर्यात')));

    final q28 = sr14.singleWhere((item) => item.questionNumber == 28);
    expect(q28.answerInHindi, 'विकल्प 2 — पावागढ़ सौर पार्क – पंजाब');
    expect(q28.explanationHindi, contains('Pavagada'));
    expect(q28.explanationHindi, contains('कर्नाटक'));
    expect(q28.explanationHindi, contains('पंजाब में नहीं'));

    final q29 = sr14.singleWhere((item) => item.questionNumber == 29);
    expect(q29.explanationHindi, contains('अमेरिका'));
    expect(q29.explanationHindi, contains('52.9%'));
    expect(q29.explanationHindi, contains('32.8%'));
    expect(q29.explanationHindi, contains('2% से 4.3%'));

    final q30 = sr14.singleWhere((item) => item.questionNumber == 30);
    expect(q30.explanationHindi, contains('53.5%'));
    expect(q30.explanationHindi, contains('88% से अधिक'));
    expect(q30.explanationHindi, contains('USD 825.3 billion'));
    expect(q30.explanationHindi, contains('6.1%'));
  });

  test('SR-14 GK Q31-Q40 matches RPSC model key and official oilseed data', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr14 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-14-Q') &&
            item.questionNumber >= 31 &&
            item.questionNumber <= 40)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const modelKey = <int>[2, 3, 4, 1, 2, 3, 2, 1, 2, 1];

    expect(sr14, hasLength(10));
    expect(
      sr14.map((item) => item.modelKeyOptionNumber).toList(),
      modelKey,
    );
    for (final item in sr14) {
      expect(item.answerKeyStatus, 'RPSC_MODEL_ANSWER_KEY_2026-07-30');
      expect(
        item.answerReviewStatus,
        'RPSC_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_PENDING; INDEPENDENT_REVIEW_PENDING',
      );
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(
        item.previousYearPaperLane,
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM',
      );
      expect(item.liveDatabaseWrite, isFalse);
    }

    final q33 = sr14.singleWhere((item) => item.questionNumber == 33);
    expect(q33.answerInHindi, 'विकल्प 4 — राजस्थान, मध्य प्रदेश और महाराष्ट्र');
    expect(q33.explanationHindi, contains('राजस्थान 9.20 मिलियन टन'));
    expect(q33.explanationHindi, contains('मध्य प्रदेश 8.25 मिलियन टन'));
    expect(q33.explanationHindi, contains('महाराष्ट्र 7.79 मिलियन टन'));
    expect(q33.explanationHindi, contains('desagri.gov.in'));

    final q34 = sr14.singleWhere((item) => item.questionNumber == 34);
    expect(q34.explanationHindi, contains('अनु. 15'));
    expect(q34.explanationHindi, contains('अनु. 29-30'));
    expect(q34.explanationHindi, contains('अनु. 14'));

    final q35 = sr14.singleWhere((item) => item.questionNumber == 35);
    expect(q35.explanationHindi, contains('4 नवम्बर 1948'));
    expect(q35.explanationHindi, contains('मद्रास से नहीं'));

    final q36 = sr14.singleWhere((item) => item.questionNumber == 36);
    expect(q36.explanationHindi, contains('31 दिसम्बर 2014'));
    expect(q36.explanationHindi, contains('पाकिस्तान, अफ़गानिस्तान, बांग्लादेश'));

    final q38 = sr14.singleWhere((item) => item.questionNumber == 38);
    expect(q38.explanationHindi, contains('किसी भी न्यायालय द्वारा प्रवर्तनीय नहीं'));

    final q39 = sr14.singleWhere((item) => item.questionNumber == 39);
    expect(q39.explanationHindi, contains('अनुच्छेद 352(3)'));
    expect(q39.explanationHindi, contains('लिखित विनिश्चय'));

    final q40 = sr14.singleWhere((item) => item.questionNumber == 40);
    expect(q40.explanationHindi, contains('दसवीं अनुसूची'));
    expect(q40.explanationHindi, contains('सभापति'));
  });

  test('SR-26 Q1-Q10 are source-page matched Hindi candidates with RPSC model-key answers and separate paper references', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-26-Q') && item.questionNumber <= 10)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      1: 4, 2: 1, 3: 3, 4: 4, 5: 2,
      6: 4, 7: 3, 8: 1, 9: 3, 10: 1,
    };
    expect(sr26, hasLength(10));
    expect(sr26.map((item) => item.questionNumber).toList(), List<int>.generate(10, (i) => i + 1));
    expect(sr26.map((item) => item.candidateId).toSet(), hasLength(10));
    for (final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.answerReviewStatus, 'OFFICIAL_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_NOT_ESTABLISHED; INDEPENDENT_REVIEW_PENDING');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 5 ? 2 : 3);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 4 — नागपुर');
    expect(sr26[1].answerInHindi, 'विकल्प 1 — A और B दोनों सत्य हैं');
    expect(sr26[7].answerInHindi, 'विकल्प 1 — (A)-(iv), (B)-(iii), (C)-(i), (D)-(ii)');
  });

  test('SR-26 Q11-Q20 are separate page-image-matched Hindi candidates with RPSC model-key answers', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
            item.questionNumber >= 11 &&
            item.questionNumber <= 20)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      11: 4, 12: 2, 13: 4, 14: 4, 15: 2,
      16: 1, 17: 4, 18: 4, 19: 4, 20: 2,
    };
    expect(sr26, hasLength(10));
    expect(sr26.map((item) => item.questionNumber).toList(), <int>[11,12,13,14,15,16,17,18,19,20]);
    for (final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 16 ? 4 : 5);
    }
    final q11 = sr26.firstWhere((item) => item.questionNumber == 11);
    expect(q11.answerInHindi, 'विकल्प 4 — कपिल मुनि — कार्तिक अमावस्या');
    expect(q11.answerReviewFlag, contains('SECONDARY_SOURCE_DISAGREES'));
    expect(q11.answerReviewStatus, contains('CONFLICTING_SECONDARY_EXPLANATION'));
    expect(sr26.firstWhere((item) => item.questionNumber == 12).answerInHindi, 'विकल्प 2 — पुरुषों का ऊपरी वस्त्र');
    expect(sr26.firstWhere((item) => item.questionNumber == 15).answerInHindi, 'विकल्प 2 — सीताराम भट्ट पर्वणीकर');
    expect(sr26.firstWhere((item) => item.questionNumber == 20).answerInHindi, 'विकल्प 2 — दयालदास');
  });

  test('SR-26 Q21-Q30 are source-page matched Hindi candidates with RPSC model-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
            item.questionNumber >= 21 &&
            item.questionNumber <= 30)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      21: 4, 22: 2, 23: 2, 24: 2, 25: 1,
      26: 4, 27: 1, 28: 1, 29: 3, 30: 2,
    };
    expect(sr26, hasLength(10));
    expect(sr26.map((item) => item.questionNumber).toList(), <int>[21,22,23,24,25,26,27,28,29,30]);
    for (final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber <= 22 ? 5 : item.questionNumber <= 27 ? 6 : 7;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 4 — 1225 मीटर');
    expect(sr26[1].answerInHindi, 'विकल्प 2 — 2023');
    expect(sr26.last.answerInHindi, 'विकल्प 2 — भालू');
  });

  test('SR-26 Q31-Q40 are page-matched Hindi candidates with RPSC model-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
      item.questionNumber >= 31 && item.questionNumber <= 40).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{31:1,32:2,33:2,34:1,35:1,36:1,37:2,38:1,39:3,40:1};
    expect(sr26, hasLength(10));
    expect(sr26.map((item)=>item.questionNumber).toList(), <int>[31,32,33,34,35,36,37,38,39,40]);
    for(final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.sourceReference, startsWith('SR-26 — RPSC Assistant Professor'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage=item.questionNumber<=33?7:item.questionNumber<=37?8:9;
      expect(item.pdfPage,expectedPage);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 1 — जोधपुर');
    expect(sr26.last.answerInHindi, 'विकल्प 1 — भरतपुर');
  });

  test('SR-26 Q41-Q50 are page-matched Hindi candidates with RPSC model-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
      item.questionNumber >= 41 && item.questionNumber <= 50).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{41:2,42:4,43:3,44:2,45:2,46:4,47:1,48:1,49:2,50:1};
    expect(sr26, hasLength(10));
    expect(sr26.map((item)=>item.questionNumber).toList(), <int>[41,42,43,44,45,46,47,48,49,50]);
    for(final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.sourceReference, startsWith('SR-26 — RPSC Assistant Professor'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber <= 42 ? 9 : item.questionNumber <= 46 ? 10 : 11;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 2 — केवल (i) और (iii) सही हैं');
    expect(sr26.firstWhere((item) => item.questionNumber == 43).answerInHindi, 'विकल्प 3 — (i) और (ii) दोनों सही हैं');
    expect(sr26.firstWhere((item) => item.questionNumber == 49).explanationHindi, contains('30 दिनों'));
    expect(sr26.last.answerInHindi, 'विकल्प 1 — राष्ट्रपति एवं प्रधानमंत्री');
  });

  test('SR-26 Q51-Q60 are page-matched Hindi candidates with RPSC model-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
      item.questionNumber >= 51 && item.questionNumber <= 60).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{51:4,52:3,53:3,54:2,55:4,56:4,57:1,58:3,59:4,60:3};
    expect(sr26, hasLength(10));
    expect(sr26.map((item)=>item.questionNumber).toList(), <int>[51,52,53,54,55,56,57,58,59,60]);
    for(final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.sourceReference, startsWith('SR-26 — RPSC Assistant Professor'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 55 ? 12 : 13);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 4 — हीरालाल देवपुरा → माणिकचंद सुराणा → बी.डी. कल्ला');
    expect(sr26[1].answerInHindi, 'विकल्प 3 — लोकतंत्र और विविधता की अभिवृद्धि');
    expect(sr26.firstWhere((item)=>item.questionNumber==58).answerReviewFlag, contains('INDEPENDENT_REVIEW_REQUIRED'));
    expect(sr26.firstWhere((item)=>item.questionNumber==59).answerInHindi, 'विकल्प 4 — अनुच्छेद 320(3)');
    expect(sr26.last.answerInHindi, 'विकल्प 3 — मुख्य सचिव');

    const expectedMappings = <int, String>{
      51: 'catalog.rajasthan_polity_and_administration_rajasthan_state_institutions_state_finance_commission',
      52: 'catalog.indian_polity_constitution',
      54: 'catalog.rajasthan_polity_and_administration_state_government_chief_minister_and_council_of_ministers',
      55: 'catalog.indian_polity_constitution',
      56: 'catalog.indian_polity_constitution',
      58: 'catalog.rajasthan_polity_and_administration_administration_and_law_district_administration',
      59: 'catalog.indian_polity_constitutional_bodies',
      60: 'catalog.rajasthan_polity_and_administration_administration_and_law_district_administration',
    };
    for (final item in sr26) {
      if (expectedMappings.containsKey(item.questionNumber)) {
        expect(item.conceptId, expectedMappings[item.questionNumber]);
      }
    }
    expect(sr26.firstWhere((item) => item.questionNumber == 58).answerReviewFlag,
        contains('INDEPENDENT_REVIEW_REQUIRED'));
  });


  test('SR-26 Q61-Q70 are source-page matched Hindi candidates with RPSC model-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
      item.questionNumber >= 61 && item.questionNumber <= 70).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{61:2,62:4,63:1,64:3,65:4,66:2,67:3,68:2,69:3,70:3};
    expect(sr26, hasLength(10));
    expect(sr26.map((item)=>item.questionNumber).toList(), <int>[61,62,63,64,65,66,67,68,69,70]);
    for(final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.sourceReference, startsWith('SR-26 — RPSC Assistant Professor'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber <= 65 ? 14 : item.questionNumber <= 69 ? 15 : 16;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 2 — 10.60 प्रतिशत');
    expect(sr26[4].answerInHindi, 'विकल्प 4 — 9.54 प्रतिशत');
    expect(sr26[5].answerInHindi, 'विकल्प 2 — (A) और (B) दोनों सही हैं');
    expect(sr26[6].answerInHindi, 'विकल्प 3 — निवेश संवर्धन के लिए एकल खिड़की निपटान व्यवस्था को सुदृढ़ बनाना');
    expect(sr26.last.answerInHindi, 'विकल्प 3 — पीएम सूर्य घर मुफ्त बिजली योजना');
    expect(sr26.firstWhere((item)=>item.questionNumber==63).answerReviewFlag,
      contains('PRIMARY_PROJECT_FINANCING_DOCUMENT_NOT_RECONCILED'));
    expect(sr26.firstWhere((item)=>item.questionNumber==69).relatedConceptIds,
      contains('catalog.rajasthan_economy_planning_and_development_health_services_and_arogya'));
  });


  test('SR-26 Q71-Q80 are source-page matched Hindi candidates with RPSC model-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
      item.questionNumber >= 71 && item.questionNumber <= 80).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{71:2,72:3,73:1,74:1,75:1,76:4,77:1,78:2,79:4,80:3};
    expect(sr26, hasLength(10));
    expect(sr26.map((item)=>item.questionNumber).toList(), <int>[71,72,73,74,75,76,77,78,79,80]);
    for(final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.sourceReference, startsWith('SR-26 — RPSC Assistant Professor'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber <= 74 ? 16 : item.questionNumber <= 79 ? 17 : 18;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 2 — ₹2 लाख');
    expect(sr26[1].answerInHindi, 'विकल्प 3 — जोधपुर');
    expect(sr26[2].answerInHindi, 'विकल्प 1 — राजीविका के माध्यम से महिला स्वयं सहायता समूहों द्वारा');
    expect(sr26[4].answerInHindi, 'विकल्प 1 — पशुधन');
    expect(sr26[8].answerInHindi, 'विकल्प 4 — 60 प्रतिशत');
    expect(sr26.last.answerReviewFlag, contains('PRIMARY_AASTHA_CARD_SCHEME_NOTIFICATION_NOT_LOCATED'));
  });


  test('SR-26 Q81-Q90 are source-page matched Hindi candidates with RPSC model-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
      item.questionNumber >= 81 && item.questionNumber <= 90).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{81:1,82:4,83:2,84:1,85:2,86:1,87:4,88:2,89:1,90:2};
    expect(sr26, hasLength(10));
    expect(sr26.map((item)=>item.questionNumber).toList(), <int>[81,82,83,84,85,86,87,88,89,90]);
    for(final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.sourceReference, startsWith('SR-26 — RPSC Assistant Professor'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber <= 84 ? 18 : item.questionNumber <= 89 ? 19 : 20;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 1 — पंजाब');
    expect(sr26[1].answerInHindi, 'विकल्प 4 — जयपुर सैन्य स्टेशन');
    expect(sr26[3].answerInHindi, 'विकल्प 1 — स्कीट');
    expect(sr26[4].answerInHindi, 'विकल्प 2 — (A), (B) एवं (C)');
    expect(sr26[6].answerInHindi, 'विकल्प 4 — 98.39 प्रतिशत');
    expect(sr26[7].answerInHindi, 'विकल्प 2 — योगा फॉर सेल्फ एंड सोसायटी');
    expect(sr26.last.answerInHindi, 'विकल्प 2 — सोनाली सुथार');
    expect(sr26.firstWhere((item)=>item.questionNumber==82).answerReviewFlag, isEmpty);
    expect(sr26.firstWhere((item)=>item.questionNumber==85).answerReviewFlag, contains('RECALCULATION_PENDING'));
    expect(sr26.firstWhere((item)=>item.questionNumber==90).conceptId,
      'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_rajasthani_literature');
  });


  test('SR-26 Q91-Q100 are source-page matched Hindi candidates with RPSC model-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr26 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-26-Q') &&
      item.questionNumber >= 91 && item.questionNumber <= 100).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{91:4,92:2,93:2,94:2,95:2,96:1,97:2,98:3,99:3,100:4};
    expect(sr26, hasLength(10));
    expect(sr26.map((item)=>item.questionNumber).toList(), <int>[91,92,93,94,95,96,97,98,99,100]);
    for(final item in sr26) {
      expect(item.examName, 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)');
      expect(item.examDate, '2024-09-08');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.'));
      expect(item.sourceReference, startsWith('SR-26 — RPSC Assistant Professor'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber <= 94 ? 20 : item.questionNumber <= 98 ? 21 : 22;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr26.first.answerInHindi, 'विकल्प 4 — लेफ्टिनेंट जनरल मनजिंदर सिंह');
    expect(sr26[1].answerInHindi, 'विकल्प 2 — बीकानेर एवं उदयपुर');
    expect(sr26[5].answerInHindi, 'विकल्प 1 — 8.26%');
    expect(sr26[7].answerInHindi, 'विकल्प 3 — अशोक कुमार पारख');
    expect(sr26[8].answerInHindi, 'विकल्प 3 — (A) एवं (C)');
    expect(sr26.last.answerInHindi, 'विकल्प 4 — 25 लाख रुपये');
    expect(sr26.firstWhere((item)=>item.questionNumber==98).answerReviewFlag, isEmpty);
  });


  test('SR-27 Q1-Q10 are source-page matched Hindi candidates with RPSC final-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-27-Q') && item.questionNumber <= 10).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{1:1,2:1,3:2,4:3,5:4,6:1,7:4,8:4,9:3,10:2};
    expect(sr27, hasLength(10));
    expect(sr27.map((item)=>item.questionNumber).toList(), <int>[1,2,3,4,5,6,7,8,9,10]);
    for(final item in sr27) {
      expect(item.examName, 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject');
      expect(item.examDate, '2024-08-25');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf'));
      expect(item.sourceReference, startsWith('SR-27 — RPSC Assistant Statistical Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 5 ? 2 : 3);
    }
    expect(sr27.first.answerInHindi, 'विकल्प 1 — मिर्जा राजा जय सिंह');
    expect(sr27[1].answerInHindi, 'विकल्प 1 — (ii), (iii) और (iv)');
    expect(sr27[2].answerInHindi, 'विकल्प 2 — बांकिया');
    expect(sr27[3].conceptId, 'catalog.rajasthan_art_and_culture_painting_and_handicrafts_nathdwara_school');
    expect(sr27[5].answerInHindi, 'विकल्प 1 — जमनालाल बजाज');
    expect(sr27[6].answerInHindi, 'विकल्प 4 — संत चरणदास');
    expect(sr27[8].answerInHindi, 'विकल्प 3 — (i), (ii) और (iv)');
    expect(sr27.last.answerInHindi, 'विकल्प 2 — बंशीधर शर्मा');
  });


  test('SR-27 Q11-Q20 are source-page matched Hindi candidates with RPSC final-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
      item.questionNumber >= 11 && item.questionNumber <= 20).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{11:2,12:2,13:2,14:3,15:4,16:4,17:2,18:1,19:3,20:1};
    expect(sr27, hasLength(10));
    expect(sr27.map((item)=>item.questionNumber).toList(), <int>[11,12,13,14,15,16,17,18,19,20]);
    for(final item in sr27) {
      expect(item.examName, 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject');
      expect(item.examDate, '2024-08-25');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf'));
      expect(item.sourceReference, startsWith('SR-27 — RPSC Assistant Statistical Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 13 ? 4 : item.questionNumber <= 19 ? 5 : 6);
    }
    expect(sr27.first.answerInHindi, 'विकल्प 2 — (iii) और (iv)');
    expect(sr27[1].answerInHindi, 'विकल्प 2 — गोयनका हवेली, फतेहपुर');
    expect(sr27[2].answerInHindi, 'विकल्प 2 — A-(iii), B-(ii), C-(i), D-(iv)');
    expect(sr27[3].answerInHindi, 'विकल्प 3 — (i), (ii) और (iii)');
    expect(sr27[4].answerInHindi, 'विकल्प 4 — हर्षनाथ');
    expect(sr27[5].answerInHindi, 'विकल्प 4 — 5');
    expect(sr27[6].answerInHindi, 'विकल्प 2 — 81.73%');
    expect(sr27[7].answerInHindi, 'विकल्प 1 — धूनी — सीकर');
    expect(sr27[8].answerInHindi, 'विकल्प 3 — राजस्थान के कुल अपवाह क्षेत्र का 5.6 प्रतिशत');
    expect(sr27.last.answerInHindi, 'विकल्प 1 — जैसलमेर');
  });


  test('SR-27 Q21-Q30 are source-page matched Hindi candidates with RPSC final-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
      item.questionNumber >= 21 && item.questionNumber <= 30).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{21:1,22:4,23:4,24:2,25:2,26:1,27:1,28:3,29:2,30:1};
    expect(sr27, hasLength(10));
    expect(sr27.map((item)=>item.questionNumber).toList(), <int>[21,22,23,24,25,26,27,28,29,30]);
    for(final item in sr27) {
      expect(item.examName, 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject');
      expect(item.examDate, '2024-08-25');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf'));
      expect(item.sourceReference, startsWith('SR-27 — RPSC Assistant Statistical Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 25 ? 6 : 7);
    }
    expect(sr27.first.answerInHindi, 'विकल्प 1 — II-B');
    expect(sr27.first.answerReviewFlag, contains('CROP_SEASON_CONFLICT'));
    expect(sr27[1].answerInHindi, 'विकल्प 4 — किशनगढ़, अजमेर');
    expect(sr27[2].answerInHindi, 'विकल्प 4 — काली मृदा');
    expect(sr27[3].conceptId, 'catalog.rajasthan_geography_location_and_physical_features_regional_highlands_plains');
    expect(sr27[4].answerInHindi, 'विकल्प 2 — लगभग 16,655 वर्ग किमी');
    expect(sr27[5].answerInHindi, 'विकल्प 1 — A, B, C और D सभी');
    expect(sr27[6].answerInHindi, 'विकल्प 1 — पुरुष ₹4,000 और महिला ₹4,500 प्रतिमाह');
    expect(sr27[7].answerInHindi, 'विकल्प 3 — 50 : 50');
    expect(sr27[8].answerInHindi, 'विकल्प 2 — A, B, C और D सभी');
    expect(sr27.last.answerInHindi, 'विकल्प 1 — कोटा');
  });


  test('SR-27 Q31-Q40 are source-page matched Hindi candidates with RPSC final-key options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
      item.questionNumber >= 31 && item.questionNumber <= 40).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{31:3,32:3,33:4,34:3,35:1,36:3,37:4,38:2,39:2,40:3};
    expect(sr27, hasLength(10));
    expect(sr27.map((item)=>item.questionNumber).toList(), <int>[31,32,33,34,35,36,37,38,39,40]);
    for(final item in sr27) {
      expect(item.examName, 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject');
      expect(item.examDate, '2024-08-25');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf'));
      expect(item.sourceReference, startsWith('SR-27 — RPSC Assistant Statistical Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber == 31 ? 7 : item.questionNumber <= 36 ? 8 : 9;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr27.first.answerInHindi, 'विकल्प 3 — कृष एवं भूमि (AI Krish और AI Bhoomi)');
    expect(sr27[1].answerInHindi, 'विकल्प 3 — केवल कथन (i) सत्य है');
    expect(sr27[2].answerInHindi, 'विकल्प 4 — प्रोफेसर कैलाश चन्द सोडाणी');
    expect(sr27[3].answerInHindi, 'विकल्प 3 — आलोक शुक्ला');
    expect(sr27[4].answerInHindi, 'विकल्प 1 — तृतीय स्थान');
    expect(sr27[5].answerInHindi, 'विकल्प 3 — जोगाराम पटेल');
    expect(sr27[6].answerInHindi, 'विकल्प 4 — चौथे स्थान पर');
    expect(sr27[7].answerInHindi, 'विकल्प 2 — मार्च, 2024');
    expect(sr27[8].answerInHindi, 'विकल्प 2 — ₹500 करोड़');
    expect(sr27.last.answerInHindi, 'विकल्प 3 — चिदानंद नाइक');
  });


  test('SR-27 Q41-Q50 load nine valid statistics candidates and preserve deleted Q47 separately', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
      item.questionNumber >= 41 && item.questionNumber <= 50).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{41:1,42:1,43:3,44:2,45:1,46:3,48:3,49:3,50:1};
    expect(sr27, hasLength(9));
    expect(sr27.map((item)=>item.questionNumber).toList(), <int>[41,42,43,44,45,46,48,49,50]);
    for(final item in sr27) {
      expect(item.examName, 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject');
      expect(item.examDate, '2024-08-25');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_statistics_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf'));
      expect(item.sourceReference, startsWith('SR-27 — RPSC Assistant Statistical Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber == 41 ? 9 : item.questionNumber <= 46 ? 10 : 11;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr27.first.answerInHindi, 'विकल्प 1 — 10.30');
    expect(sr27[1].answerInHindi, 'विकल्प 1 — S² / (M S_b²)');
    expect(sr27[2].answerInHindi, 'विकल्प 3 — |Σ − K I| = 0');
    expect(sr27[3].answerInHindi, 'विकल्प 2 — द्विपद बंटन');
    expect(sr27[4].answerInHindi, 'विकल्प 1 — हॉटेलिंग T² बंटन');
    expect(sr27[5].answerInHindi, 'विकल्प 3 — N(1, π/20)');
    expect(sr27[6].answerInHindi, 'विकल्प 3 — μ₃ = 0');
    expect(sr27[7].answerInHindi, 'विकल्प 3 — √n (x̄−θ)/σ');
    expect(sr27.last.answerInHindi, 'विकल्प 1 — परीक्षण की शक्ति ≥ α');

    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_q41_50_candidates.json')) as Map<String,dynamic>;
    expect(raw['source_question_count'], 10);
    expect(raw['candidate_count'], 9);
    final excluded = (raw['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(excluded, hasLength(1));
    expect(excluded.single['question_number'], 47);
    expect(excluded.single['final_answer_key_value'], '*');
    expect(excluded.single['deletion_status'], 'RPSC_OFFICIAL_FINAL_KEY_MARKED_DELETED');
    expect(excluded.single['options_hi'], hasLength(4));
  });


  test('SR-27 Q51-Q60 load nine valid statistics candidates and preserve deleted Q54 separately', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
      item.questionNumber >= 51 && item.questionNumber <= 60).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{51:2,52:3,53:3,55:1,56:2,57:4,58:4,59:1,60:4};
    expect(sr27, hasLength(9));
    expect(sr27.map((item)=>item.questionNumber).toList(), <int>[51,52,53,55,56,57,58,59,60]);
    for(final item in sr27) {
      expect(item.examName, 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject');
      expect(item.examDate, '2024-08-25');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf'));
      expect(item.sourceReference, startsWith('SR-27 — RPSC Assistant Statistical Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber <= 52 ? 11 : item.questionNumber <= 57 ? 12 : 13;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr27.first.answerInHindi, 'विकल्प 2 — राष्ट्रीय नमूना सर्वेक्षण संगठन (NSSO)');
    expect(sr27[1].answerInHindi, 'विकल्प 3 — न्यूनतम');
    expect(sr27[2].answerInHindi, 'विकल्प 3 — 66.67%');
    expect(sr27[3].answerInHindi, contains('v₂'));
    expect(sr27[4].answerInHindi, contains('T×Yₙ'));
    expect(sr27[5].answerInHindi, 'विकल्प 4 — भीतर से सजातीय तथा परस्पर विषमजातीय');
    expect(sr27[6].answerInHindi, contains('8/3'));
    expect(sr27[7].answerInHindi, 'विकल्प 1 — Nȳ');
    expect(sr27.last.answerInHindi, contains('विकल्प 4'));

    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_q51_60_candidates.json')) as Map<String,dynamic>;
    expect(raw['source_question_count'], 10);
    expect(raw['candidate_count'], 9);
    final excluded = (raw['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(excluded, hasLength(1));
    expect(excluded.single['question_number'], 54);
    expect(excluded.single['final_answer_key_value'], '*');
    expect(excluded.single['deletion_status'], 'RPSC_OFFICIAL_FINAL_KEY_MARKED_DELETED');
    expect(excluded.single['options_hi'], hasLength(4));
  });


  test('SR-27 Statistics Q61-Q70 loads ten Hindi final-key review candidates with explanations', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 61 &&
            item.questionNumber <= 70)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      61: 3, 62: 2, 63: 3, 64: 2, 65: 3,
      66: 2, 67: 4, 68: 1, 69: 4, 70: 1,
    };
    expect(sr27, hasLength(10));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr27) {
      expect(item.subject, 'भारत सामान्य अध्ययन');
      expect(item.topic, 'सांख्यिकी एवं मात्रात्मक विश्लेषण');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_statistics_'));
      expect(item.pdfPage, inInclusiveRange(13, 15));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.answerReviewFlag,
          'ORIGINAL_PAGE_IMAGE_VISUAL_QA_PENDING; INDEPENDENT_PROOFREADING_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    expect(sr27.firstWhere((item) => item.questionNumber == 61).conceptId,
        'catalog.indian_statistics_moments_skewness_dispersion');
    expect(sr27.firstWhere((item) => item.questionNumber == 62).conceptId,
        'catalog.indian_statistics_sampling_theory');
    expect(sr27.firstWhere((item) => item.questionNumber == 65).conceptId,
        'catalog.indian_statistics_time_series_analysis');
    expect(sr27.firstWhere((item) => item.questionNumber == 69).conceptId,
        'catalog.indian_statistics_anova_and_experimental_design');
    expect(sr27.firstWhere((item) => item.questionNumber == 70).conceptId,
        'catalog.indian_statistics_time_series_analysis');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q61_70_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-27 Statistics Q71-Q80 loads ten Hindi final-key candidates with explanations', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 71 &&
            item.questionNumber <= 80)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      71: 2, 72: 3, 73: 4, 74: 1, 75: 4,
      76: 4, 77: 1, 78: 4, 79: 3, 80: 4,
    };
    expect(sr27, hasLength(10));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr27) {
      expect(item.subject, 'भारत सामान्य अध्ययन');
      expect(item.topic, 'सांख्यिकी एवं मात्रात्मक विश्लेषण');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_statistics_'));
      expect(item.pdfPage, inInclusiveRange(15, 17));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.answerReviewFlag,
          'ORIGINAL_PAGE_IMAGE_VISUAL_QA_PENDING; INDEPENDENT_PROOFREADING_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    expect(sr27.firstWhere((item) => item.questionNumber == 71).conceptId,
        'catalog.indian_statistics_probability_distributions_and_random_variables');
    expect(sr27.firstWhere((item) => item.questionNumber == 73).conceptId,
        'catalog.indian_statistics_anova_and_experimental_design');
    expect(sr27.firstWhere((item) => item.questionNumber == 75).conceptId,
        'catalog.indian_statistics_multivariate_analysis');
    expect(sr27.firstWhere((item) => item.questionNumber == 78).conceptId,
        'catalog.indian_statistics_sampling_theory');
    expect(sr27.firstWhere((item) => item.questionNumber == 80).conceptId,
        'catalog.indian_statistics_official_statistical_system');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q71_80_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-27 Statistics Q81-Q90 loads ten Hindi final-key candidates with explanations', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 81 &&
            item.questionNumber <= 90)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      81: 1, 82: 4, 83: 3, 84: 1, 85: 4,
      86: 1, 87: 3, 88: 2, 89: 1, 90: 3,
    };
    expect(sr27, hasLength(10));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr27) {
      expect(item.subject, 'भारत सामान्य अध्ययन');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(17, 18));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.answerReviewFlag,
          'ORIGINAL_PAGE_IMAGE_VISUAL_QA_PENDING; INDEPENDENT_PROOFREADING_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    expect(sr27.firstWhere((item) => item.questionNumber == 81).conceptId,
        'catalog.indian_statistics_probability_distributions_and_random_variables');
    expect(sr27.firstWhere((item) => item.questionNumber == 84).conceptId,
        'catalog.indian_statistics_hypothesis_testing');
    expect(sr27.firstWhere((item) => item.questionNumber == 85).conceptId,
        'catalog.indian_statistics_anova_and_experimental_design');
    expect(sr27.firstWhere((item) => item.questionNumber == 86).conceptId,
        'catalog.indian_economy_statistics_index_numbers');
    expect(sr27.firstWhere((item) => item.questionNumber == 87).conceptId,
        'catalog.indian_statistics_correlation_and_variance');
    expect(sr27.firstWhere((item) => item.questionNumber == 89).conceptId,
        'catalog.indian_statistics_anova_and_experimental_design');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q81_90_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-27 Q91-Q100 loads ten Hindi final-key candidates including Rajasthan livestock item', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 91 &&
            item.questionNumber <= 100)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      91: 3, 92: 2, 93: 4, 94: 2, 95: 2,
      96: 1, 97: 3, 98: 3, 99: 3, 100: 1,
    };
    expect(sr27, hasLength(10));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr27) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(19, 21));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.answerReviewFlag,
          'ORIGINAL_PAGE_IMAGE_VISUAL_QA_PENDING; INDEPENDENT_PROOFREADING_PENDING');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    final q98 = sr27.firstWhere((item) => item.questionNumber == 98);
    expect(q98.subject, 'राजस्थान अर्थव्यवस्था');
    expect(q98.topic, 'कृषि एवं पशुपालन');
    expect(q98.subtopic, 'पशुपालन एवं पशुगणना');
    expect(q98.conceptId, 'catalog.rajasthan_economy_agriculture_and_livestock_animal_husbandry');
    expect(q98.answerInHindi, 'विकल्प 3 — 11.26%');
    expect(sr27.firstWhere((item) => item.questionNumber == 94).conceptId,
        'catalog.indian_statistics_anova_and_experimental_design');
    expect(sr27.firstWhere((item) => item.questionNumber == 100).conceptId,
        'catalog.indian_statistics_correlation_and_variance');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q91_100_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-27 Q102-Q110 loads nine Maths and Statistics candidates and records Q101 OCR skip', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 101 &&
            item.questionNumber <= 110)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      102: 3, 103: 4, 104: 3, 105: 1, 106: 4,
      107: 3, 108: 1, 109: 4, 110: 4,
    };
    expect(sr27, hasLength(9));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    expect(sr27.any((item) => item.questionNumber == 101), isFalse);
    for (final item in sr27) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(21, 23));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    expect(sr27.firstWhere((item) => item.questionNumber == 106).subject, 'गणित');
    expect(sr27.firstWhere((item) => item.questionNumber == 106).topic,
        'संक्रियात्मक अनुसंधान एवं अनुकूलन');
    expect(sr27.firstWhere((item) => item.questionNumber == 107).conceptId,
        'catalog.indian_mathematics_linear_algebra');
    expect(sr27.firstWhere((item) => item.questionNumber == 108).conceptId,
        'catalog.indian_mathematics_orthogonal_polynomials');
    expect(sr27.firstWhere((item) => item.questionNumber == 109).conceptId,
        'catalog.indian_mathematics_differential_equations');
    expect(sr27.firstWhere((item) => item.questionNumber == 110).conceptId,
        'catalog.indian_mathematics_linear_algebra');
    expect(
      sr27.firstWhere((item) => item.questionNumber == 103).answerReviewFlag,
      contains('OFFICIAL_KEY_CONDITION_STRICT_INEQUALITY'),
    );
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q101_110_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 9);
    expect(raw['source_question_count'], 10);
    expect(raw['skipped_question_numbers'], <int>[101]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-27 Mathematics Q111-Q120 loads nine readable candidates and excludes deleted Q113', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 111 &&
            item.questionNumber <= 120)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      111: 1, 112: 1, 114: 1, 115: 4, 116: 3,
      117: 4, 118: 2, 119: 2, 120: 2,
    };
    expect(sr27, hasLength(9));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    expect(sr27.any((item) => item.questionNumber == 113), isFalse);
    for (final item in sr27) {
      expect(item.subject, 'गणित');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_mathematics_'));
      expect(item.pdfPage, inInclusiveRange(23, 24));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    expect(sr27.firstWhere((item) => item.questionNumber == 111).conceptId,
        'catalog.indian_mathematics_differential_equations');
    expect(sr27.firstWhere((item) => item.questionNumber == 112).conceptId,
        'catalog.indian_mathematics_series_and_convergence');
    expect(sr27.firstWhere((item) => item.questionNumber == 116).conceptId,
        'catalog.indian_mathematics_numerical_methods');
    expect(sr27.firstWhere((item) => item.questionNumber == 117).conceptId,
        'catalog.indian_mathematics_optimization');
    expect(sr27.firstWhere((item) => item.questionNumber == 118).conceptId,
        'catalog.indian_mathematics_special_functions');
    expect(sr27.firstWhere((item) => item.questionNumber == 120).conceptId,
        'catalog.indian_mathematics_linear_algebra');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_mathematics_q111_120_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 9);
    expect(raw['source_question_count'], 10);
    expect(raw['excluded_question_numbers'], <int>[113]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-27 Mathematics Q121-Q130 loads ten Hindi final-key candidates with explanations', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 121 &&
            item.questionNumber <= 130)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      121: 1, 122: 3, 123: 2, 124: 4, 125: 1,
      126: 4, 127: 1, 128: 4, 129: 1, 130: 2,
    };
    expect(sr27, hasLength(10));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr27) {
      expect(item.subject, 'गणित');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_mathematics_'));
      expect(item.pdfPage, inInclusiveRange(25, 26));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    expect(sr27.firstWhere((item) => item.questionNumber == 121).conceptId,
        'catalog.indian_mathematics_optimization');
    expect(sr27.firstWhere((item) => item.questionNumber == 122).conceptId,
        'catalog.indian_mathematics_differential_equations');
    expect(sr27.firstWhere((item) => item.questionNumber == 124).conceptId,
        'catalog.indian_mathematics_operations_research');
    expect(sr27.firstWhere((item) => item.questionNumber == 127).conceptId,
        'catalog.indian_mathematics_orthogonal_polynomials');
    expect(sr27.firstWhere((item) => item.questionNumber == 130).conceptId,
        'catalog.indian_mathematics_differential_equations');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_mathematics_q121_130_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-27 Mathematics Q131-Q140 loads ten Hindi final-key candidates with explanations', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 131 &&
            item.questionNumber <= 140)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      131: 4, 132: 2, 133: 3, 134: 4, 135: 2,
      136: 3, 137: 1, 138: 4, 139: 2, 140: 1,
    };
    expect(sr27, hasLength(10));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr27) {
      expect(item.subject, 'गणित');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_mathematics_'));
      expect(item.pdfPage, inInclusiveRange(27, 28));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    expect(sr27.firstWhere((item) => item.questionNumber == 131).conceptId,
        'catalog.indian_mathematics_optimization');
    expect(sr27.firstWhere((item) => item.questionNumber == 132).conceptId,
        'catalog.indian_mathematics_differential_equations');
    expect(sr27.firstWhere((item) => item.questionNumber == 134).conceptId,
        'catalog.indian_mathematics_special_functions');
    expect(sr27.firstWhere((item) => item.questionNumber == 136).conceptId,
        'catalog.indian_mathematics_numerical_methods');
    expect(sr27.firstWhere((item) => item.questionNumber == 137).answerInHindi,
        'विकल्प 1 — 0.9389');
    expect(sr27.firstWhere((item) => item.questionNumber == 139).answerInHindi,
        'विकल्प 2 — J₋₁(x)');
    expect(sr27.firstWhere((item) => item.questionNumber == 140).conceptId,
        'catalog.indian_mathematics_linear_algebra');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_mathematics_q131_140_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-27 Mathematics Q141-Q150 loads ten Hindi final-key candidates with explanations', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr27 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-27-Q') &&
            item.questionNumber >= 141 &&
            item.questionNumber <= 150)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      141: 2, 142: 3, 143: 3, 144: 2, 145: 3,
      146: 3, 147: 1, 148: 1, 149: 1, 150: 2,
    };
    expect(sr27, hasLength(10));
    expect(sr27.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr27) {
      expect(item.subject, 'गणित');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_mathematics_'));
      expect(item.pdfPage, inInclusiveRange(29, 30));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-27'));
    }
    expect(sr27.firstWhere((item) => item.questionNumber == 141).answerInHindi,
        'विकल्प 2 — {(x,y)|y≤x²}');
    expect(sr27.firstWhere((item) => item.questionNumber == 145).conceptId,
        'catalog.indian_mathematics_differential_equations');
    expect(sr27.firstWhere((item) => item.questionNumber == 146).conceptId,
        'catalog.indian_mathematics_linear_algebra');
    expect(sr27.firstWhere((item) => item.questionNumber == 148).conceptId,
        'catalog.indian_mathematics_analytic_geometry');
    expect(sr27.firstWhere((item) => item.questionNumber == 149).conceptId,
        'catalog.indian_mathematics_numerical_methods');
    expect(sr27.firstWhere((item) => item.questionNumber == 150).conceptId,
        'catalog.indian_mathematics_calculus');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr27_mathematics_q141_150_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-28 Q1-Q10 are source-page matched Rajasthan GK candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr28 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-28-Q') &&
      item.questionNumber >= 1 && item.questionNumber <= 10).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{1:2,2:1,3:1,4:2,5:2,6:3,7:4,8:3,9:3,10:4};
    expect(sr28, hasLength(10));
    expect(sr28.map((item)=>item.questionNumber).toList(), <int>[1,2,3,4,5,6,7,8,9,10]);
    for(final item in sr28) {
      expect(item.examName, 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others');
      expect(item.examDate, '2024-02-25');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-28 — RPSC Statistical Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      final expectedPage = item.questionNumber <= 5 ? 2 : item.questionNumber <= 9 ? 3 : 4;
      expect(item.pdfPage, expectedPage);
    }
    expect(sr28.first.answerInHindi, 'विकल्प 2 — माही बेसिन');
    expect(sr28[1].answerInHindi, 'विकल्प 1 — पश्चिमी बनास और लूणी');
    expect(sr28[4].answerInHindi, contains('D, A, C, B'));
    expect(sr28[7].answerInHindi, contains('A-I, B-III, C-IV, D-II'));
    expect(sr28.last.answerInHindi, 'विकल्प 4 — कोटा जिला');
  });

  test('SR-28 Q11-Q19 are page-image matched Rajasthan GK candidates with official final-key answers', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr28 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-28-Q') &&
      item.questionNumber >= 11 && item.questionNumber <= 19).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{11:4,12:2,13:2,14:2,15:2,16:2,17:3,18:1,19:1};
    expect(sr28, hasLength(9));
    expect(sr28.map((item)=>item.questionNumber).toList(), <int>[11,12,13,14,15,16,17,18,19]);
    for(final item in sr28) {
      expect(item.examName, 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others');
      expect(item.examDate, '2024-02-25');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-28 — RPSC Statistical Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 17 ? 4 : 5);
    }
    expect(sr28.first.answerInHindi, 'विकल्प 4 — अंता');
    expect(sr28[1].answerInHindi, 'विकल्प 2 — अमर सागर परियोजना');
    expect(sr28[3].answerInHindi, 'विकल्प 2 — अलवर');
    expect(sr28[5].answerInHindi, 'विकल्प 2 — 2021');
    expect(sr28[6].answerInHindi, 'विकल्प 3 — टंगस्टन — जामसर');
    expect(sr28[7].answerInHindi, 'विकल्प 1 — भारतीय कृषि बीमा कम्पनी');
    expect(sr28.last.answerInHindi, 'विकल्प 1 — सूचना प्रौद्योगिकी एवं संचार विभाग');
  });


  test('SR-28 Q20-Q30 asset metadata matches its ten readable rows', () async {
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q20_30_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect((raw['items'] as List), hasLength(10));
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-28 Q20-Q30 loads ten readable candidates and keeps Q27 OCR formula skip', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr28 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-28-Q') &&
            item.questionNumber >= 20 &&
            item.questionNumber <= 30)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      20: 4, 21: 2, 22: 1, 23: 1, 24: 3,
      25: 2, 26: 1, 28: 4, 29: 2, 30: 4,
    };
    expect(sr28, hasLength(10));
    expect(sr28.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    expect(sr28.any((item) => item.questionNumber == 27), isFalse);
    for (final item in sr28) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(5, 7));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-28'));
    }
    final q23 = sr28.firstWhere((item) => item.questionNumber == 23);
    expect(q23.subject, 'राजस्थान अर्थव्यवस्था');
    expect(q23.topic, 'योजना एवं विकास');
    expect(q23.conceptId, 'catalog.rajasthan_economy_planning_and_development_state_planning');
    expect(q23.answerInHindi, 'विकल्प 1 — आर्थिक विकास');
    expect(sr28.firstWhere((item) => item.questionNumber == 24).conceptId,
        'catalog.indian_statistics_correlation_and_variance');
    expect(sr28.firstWhere((item) => item.questionNumber == 25).answerInHindi,
        'विकल्प 2 — Σdᵢ² अधिकतम होने पर');
    expect(sr28.firstWhere((item) => item.questionNumber == 28).conceptId,
        'catalog.indian_statistics_moments_skewness_dispersion');
    expect(sr28.firstWhere((item) => item.questionNumber == 29).conceptId,
        'catalog.indian_statistics_probability_distributions_and_random_variables');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q20_30_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 10);
    expect(raw['source_question_count'], 11);
    expect(raw['skipped_question_numbers'], <int>[27]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-28 Statistics Q31-Q40 loads eight candidates and records Q33 OCR skip and Q40 deleted', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr28 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-28-Q') &&
            item.questionNumber >= 31 &&
            item.questionNumber <= 40)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      31: 3, 32: 3, 34: 2, 35: 1,
      36: 2, 37: 1, 38: 1, 39: 3,
    };
    expect(sr28, hasLength(8));
    expect(sr28.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    expect(sr28.any((item) => item.questionNumber == 33), isFalse);
    expect(sr28.any((item) => item.questionNumber == 40), isFalse);
    for (final item in sr28) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId,
          'catalog.indian_statistics_probability_distributions_and_random_variables');
      expect(item.pdfPage, inInclusiveRange(7, 8));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-28'));
    }
    expect(sr28.firstWhere((item) => item.questionNumber == 32).answerInHindi,
        'विकल्प 3 — बीटा-द्वितीय बंटन β₂(1/2, 1)');
    expect(sr28.firstWhere((item) => item.questionNumber == 35).answerInHindi,
        'विकल्प 1 — 14');
    expect(sr28.firstWhere((item) => item.questionNumber == 38).answerInHindi,
        contains('1+X=1/Y'));
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q31_40_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 8);
    expect(raw['source_question_count'], 10);
    expect(raw['skipped_question_numbers'], <int>[33]);
    expect(raw['excluded_question_numbers'], <int>[40]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-28 Statistics Q41-Q50 loads nine Hindi final-key candidates and excludes deleted Q43', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr28 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-28-Q') &&
            item.questionNumber >= 41 &&
            item.questionNumber <= 50)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      41: 1, 42: 1, 44: 4, 45: 1, 46: 3,
      47: 2, 48: 3, 49: 2, 50: 2,
    };
    expect(sr28, hasLength(9));
    expect(sr28.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    expect(sr28.any((item) => item.questionNumber == 43), isFalse);
    for (final item in sr28) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_statistics_'));
      expect(item.pdfPage, inInclusiveRange(9, 11));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-28'));
    }
    expect(sr28.firstWhere((item) => item.questionNumber == 41).conceptId,
        'catalog.indian_statistics_multivariate_analysis');
    expect(sr28.firstWhere((item) => item.questionNumber == 42).conceptId,
        'catalog.indian_statistics_probability_distributions_and_random_variables');
    expect(sr28.firstWhere((item) => item.questionNumber == 44).conceptId,
        'catalog.indian_statistics_sampling_theory');
    expect(sr28.firstWhere((item) => item.questionNumber == 46).answerInHindi,
        'विकल्प 3 — विशार्ट बंटन');
    expect(sr28.firstWhere((item) => item.questionNumber == 48).conceptId,
        'catalog.indian_statistics_hypothesis_testing');
    expect(sr28.firstWhere((item) => item.questionNumber == 50).answerInHindi,
        'विकल्प 2 — द्वितीय प्रकार की त्रुटि के आकार से');
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q41_50_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 9);
    expect(raw['source_question_count'], 10);
    expect(raw['excluded_question_numbers'], <int>[43]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-28 Q125-Q150 loads readable candidates and records deleted/OCR skips', () async {
    final items=await LocalPreviousPaperCandidates.loadAll();
    final rows=items.where((x)=>x.candidateId.startsWith('GK20DEC26-SR-28-Q')&&x.questionNumber>=125&&x.questionNumber<=150).toList()..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expected=<int,int>{125:4,126:1,127:4,128:2,130:3,132:3,134:1,135:4,136:4,137:3,138:2,141:2,142:1,143:3,144:4,145:1,146:4,148:2,149:1,150:3};
    expect(rows,hasLength(20));expect(rows.map((x)=>x.questionNumber).toSet(),expected.keys.toSet());
    for(final x in rows){expect(x.modelKeyOptionNumber,expected[x.questionNumber]);expect(x.questionTextHindi,isNotEmpty);expect(x.originalQuestionTextEnglish,isNotEmpty);expect(x.optionsHindi,hasLength(4));expect(x.optionsEnglish,hasLength(4));expect(x.answerInHindi,isNotEmpty);expect(x.explanationHindi,isNotEmpty);expect(x.pdfPage,inInclusiveRange(28,31));expect(x.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');expect(x.reviewStatus,'NEEDS_REVIEW');expect(x.liveDatabaseWrite,isFalse);}
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr28_gk_q125_150_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],20);expect(raw['source_question_count'],26);expect(raw['excluded_question_numbers'],<int>[129]);expect(raw['skipped_question_numbers'],<int>[131,133,139,140,147]);expect(raw['live_database_write'],false);
  });

  test('SR-28 Q101-Q124 loads readable candidates and records deleted/OCR skips', () async {
    final items=await LocalPreviousPaperCandidates.loadAll();
    final rows=items.where((x)=>x.candidateId.startsWith('GK20DEC26-SR-28-Q')&&x.questionNumber>=101&&x.questionNumber<=124).toList()..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expected=<int,int>{116:2,119:4,120:3,121:2,122:2,123:4,124:3};
    expect(rows,hasLength(7));expect(rows.map((x)=>x.questionNumber).toSet(),expected.keys.toSet());
    for(final x in rows){expect(x.modelKeyOptionNumber,expected[x.questionNumber]);expect(x.questionTextHindi,isNotEmpty);expect(x.originalQuestionTextEnglish,isNotEmpty);expect(x.optionsHindi,hasLength(4));expect(x.optionsEnglish,hasLength(4));expect(x.answerInHindi,isNotEmpty);expect(x.explanationHindi,isNotEmpty);expect(x.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');expect(x.reviewStatus,'NEEDS_REVIEW');expect(x.liveDatabaseWrite,isFalse);}
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr28_gk_q101_124_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],7);expect(raw['source_question_count'],24);expect(raw['excluded_question_numbers'],<int>[117,118]);expect(raw['skipped_question_numbers'],List<int>.generate(15,(i)=>i+101));expect(raw['live_database_write'],false);
  });

  test('SR-28 Q81-Q100 loads readable candidates and records deleted/OCR skips', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-28-Q') && item.questionNumber >= 81 && item.questionNumber <= 100).toList()..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{81:1,82:2,83:1,84:1,85:1,86:4,88:3,89:2,90:1,91:2,92:2,94:1,98:4};
    expect(rows,hasLength(13)); expect(rows.map((x)=>x.questionNumber).toSet(),expectedKeys.keys.toSet());
    for(final item in rows){expect(item.modelKeyOptionNumber,expectedKeys[item.questionNumber]);expect(item.questionTextHindi,isNotEmpty);expect(item.originalQuestionTextEnglish,isNotEmpty);expect(item.optionsHindi,hasLength(4));expect(item.optionsEnglish,hasLength(4));expect(item.answerInHindi,isNotEmpty);expect(item.explanationHindi,isNotEmpty);expect(item.pdfPage,inInclusiveRange(18,21));expect(item.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');expect(item.reviewStatus,'NEEDS_REVIEW');expect(item.previousYearPaperLane,'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');expect(item.liveDatabaseWrite,isFalse);}
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr28_gk_q81_100_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],13);expect(raw['source_question_count'],20);expect(raw['excluded_question_numbers'],<int>[95]);expect(raw['skipped_question_numbers'],<int>[87,93,96,97,99,100]);expect(raw['review_status'],'NEEDS_REVIEW');expect(raw['live_database_write'],false);
  });

  test('SR-28 Q61-Q80 loads readable candidates and records official deletion/OCR skips', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-28-Q') &&
      item.questionNumber >= 61 && item.questionNumber <= 80).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{64:1,66:3,67:2,70:3,72:3,73:2,74:1,75:3,77:1,78:2,79:4};
    expect(rows, hasLength(11));
    expect(rows.map((x) => x.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in rows) {
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(14, 17));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q61_80_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 11);
    expect(raw['source_question_count'], 20);
    expect(raw['excluded_question_numbers'], <int>[69]);
    expect(raw['skipped_question_numbers'], <int>[61, 62, 63, 65, 68, 71, 76, 80]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-28 Statistics Q51-Q60 loads six candidates and records deleted/unreadable exclusions', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr28 = items
        .where((item) =>
            item.candidateId.startsWith('GK20DEC26-SR-28-Q') &&
            item.questionNumber >= 51 &&
            item.questionNumber <= 60)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      51: 2, 52: 3, 54: 1, 55: 1, 57: 3, 59: 2,
    };
    expect(sr28, hasLength(6));
    expect(sr28.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr28) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_statistics_'));
      expect(item.pdfPage, inInclusiveRange(11, 13));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourceReference, contains('SR-28'));
    }
    expect(sr28.firstWhere((item) => item.questionNumber == 51).conceptId,
        'catalog.indian_statistics_sampling_theory');
    expect(sr28.firstWhere((item) => item.questionNumber == 52).conceptId,
        'catalog.indian_statistics_hypothesis_testing');
    expect(sr28.firstWhere((item) => item.questionNumber == 54).answerInHindi,
        contains('n₁n₂(n₁+n₂+1)/12'));
    expect(sr28.firstWhere((item) => item.questionNumber == 55).conceptId,
        'catalog.indian_statistics_hypothesis_testing');
    expect(sr28.firstWhere((item) => item.questionNumber == 57).answerInHindi,
        'विकल्प 3 — (20, 40, 80, 140)');
    expect(sr28.firstWhere((item) => item.questionNumber == 59).conceptId,
        'catalog.indian_statistics_anova_and_experimental_design');

    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q51_60_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 6);
    expect(raw['source_question_count'], 10);
    expect(raw['skipped_question_numbers'], <int>[53, 56, 58, 60]);
    expect(raw['excluded_question_numbers'], isEmpty);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-29 Q1-Q10 are page-image matched Rajasthan GK candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr29 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      item.questionNumber >= 1 && item.questionNumber <= 10).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{1:2,2:3,3:2,4:3,5:3,6:3,7:4,8:1,9:2,10:4};
    expect(sr29, hasLength(10));
    expect(sr29.map((item)=>item.questionNumber).toList(), <int>[1,2,3,4,5,6,7,8,9,10]);
    for(final item in sr29) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-29 — RPSC Revenue Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 5 ? 2 : 3);
    }
    expect(sr29.first.answerInHindi, 'विकल्प 2 — (A) और (B)');
    expect(sr29[1].answerInHindi, 'विकल्प 3 — बीकानेर किसान आंदोलन');
    expect(sr29[2].conceptId, 'catalog.rajasthan_history_major_dynasties_rulers_and_dynastic_lineages');
    expect(sr29[2].answerInHindi, contains('बाउक–प्रतिहार'));
    expect(sr29[3].answerInHindi, 'विकल्प 3 — जेम्स टॉड');
    expect(sr29[4].answerInHindi, 'विकल्प 3 — रणथम्भौर');
    expect(sr29[6].answerInHindi, contains('अलगोजा, सतारा और नड़'));
    expect(sr29.last.answerInHindi, 'विकल्प 4 — राम मनोहर लोहिया');
  });

  test('SR-29 Q11-Q19 are page-image matched Rajasthan GK candidates with RPSC final-key answers', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr29 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      item.questionNumber >= 11 && item.questionNumber <= 19).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{11:1,12:4,13:3,14:1,15:2,16:1,17:2,18:2,19:3};
    expect(sr29, hasLength(9));
    expect(sr29.map((item)=>item.questionNumber).toList(), <int>[11,12,13,14,15,16,17,18,19]);
    for(final item in sr29) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-29 — RPSC Revenue Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 15 ? 4 : 5);
    }
    expect(sr29.first.answerInHindi, 'विकल्प 1 — किशनगढ़');
    expect(sr29[1].answerInHindi, 'विकल्प 4 — कोटा');
    expect(sr29[2].answerInHindi, startsWith('विकल्प 3 — केवल (D)'));
    expect(sr29[3].answerInHindi, contains('सही नहीं है'));
    expect(sr29[4].answerInHindi, 'विकल्प 2 — सुल्तान खाँ');
    expect(sr29[5].answerInHindi, 'विकल्प 1 — (B) और (C)');
    expect(sr29[6].answerInHindi, 'विकल्प 2 — (A), (B) और (C) सभी');
    expect(sr29[7].answerInHindi, 'विकल्प 2 — (A), (B) और (C) सभी');
    expect(sr29.last.answerInHindi, contains('आहड़'));
  });


  test('SR-29 Q20-Q28 are page-image matched Rajasthan GK candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr29 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      item.questionNumber >= 20 && item.questionNumber <= 28).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{20:4,21:4,22:2,23:2,24:4,25:2,26:2,27:1,28:2};
    expect(sr29, hasLength(9));
    expect(sr29.map((item)=>item.questionNumber).toList(), <int>[20,21,22,23,24,25,26,27,28]);
    for(final item in sr29) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-29 — RPSC Revenue Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 24 ? 6 : 7);
    }
    expect(sr29.first.answerInHindi, 'विकल्प 4 — भपंग');
    expect(sr29[1].answerInHindi, 'विकल्प 4 — जयपुर, सीकर तथा झुंझुनूँ');
    expect(sr29[2].answerInHindi, 'विकल्प 2 — ढूँढाड़');
    expect(sr29[3].answerInHindi, 'विकल्प 2 — (A) और (C)');
    expect(sr29[4].answerInHindi, 'विकल्प 4 — कपास');
    expect(sr29[5].answerInHindi, 'विकल्प 2 — बालूपुरा');
    expect(sr29[6].answerInHindi, contains('बाँध बारेठा–भरतपुर'));
    expect(sr29[7].answerInHindi, 'विकल्प 1 — जैसलमेर तथा आकल');
    expect(sr29.last.answerInHindi, 'विकल्प 2 — जोगसरिया');
  });


  test('SR-29 Q29-Q33 are page-image matched Rajasthan GK candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr29 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      item.questionNumber >= 29 && item.questionNumber <= 33).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{29:3,30:3,31:3,32:2,33:1};
    expect(sr29, hasLength(5));
    expect(sr29.map((item)=>item.questionNumber).toList(), <int>[29,30,31,32,33]);
    for(final item in sr29) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-29 — RPSC Revenue Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, 8);
    }
    expect(sr29.first.answerInHindi, contains('बाला किला–अलवर'));
    expect(sr29[1].answerInHindi, 'विकल्प 3 — राजगढ़ एवं तारानगर');
    expect(sr29[2].answerInHindi, 'विकल्प 3 — रघुनाथगढ़');
    expect(sr29[3].answerInHindi, 'विकल्प 2 — करौली तथा जालौर');
    expect(sr29.last.answerInHindi, 'विकल्प 1 — 76.2% और 87.9%');
  });


  test('SR-29 Q34-Q42 are page-image matched Rajasthan GK candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr29 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      item.questionNumber >= 34 && item.questionNumber <= 42).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{34:4,35:4,36:2,37:2,38:4,39:1,40:1,41:1,42:4};
    expect(sr29, hasLength(9));
    expect(sr29.map((item)=>item.questionNumber).toList(), <int>[34,35,36,37,38,39,40,41,42]);
    for(final item in sr29) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-29 — RPSC Revenue Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.pdfPage, item.questionNumber <= 38 ? 9 : 10);
    }
    expect(sr29.first.conceptId, 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_damor');
    expect(sr29.first.answerInHindi, 'विकल्प 4 — सीमलवाड़ा पंचायत समिति');
    expect(sr29[1].answerInHindi, 'विकल्प 4 — काँच — भीलवाड़ा');
    expect(sr29[2].answerInHindi, 'विकल्प 2 — देवगढ़ का पीडमाण्ट मैदान');
    expect(sr29[3].answerInHindi, 'विकल्प 2 — पैंडा');
    expect(sr29[4].answerInHindi, contains('लौह अयस्क–काली पहाड़ी'));
    expect(sr29[5].answerInHindi, 'विकल्प 1 — सोम नदी');
    expect(sr29[6].answerInHindi, 'विकल्प 1 — धौलपुर, अलवर, झुंझुनूँ');
    expect(sr29[7].answerInHindi, 'विकल्प 1 — केवल (c) सही है');
    expect(sr29.last.answerInHindi, 'विकल्प 4 — 158');
  });


  test('SR-29 Rajasthan GK priority batch keeps Indian GK deferred and deleted Q54 excluded', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr29 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      <int>{44,46,48,49,50,52}.contains(item.questionNumber)).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{44:1,46:2,48:2,49:4,50:4,52:1};
    expect(sr29, hasLength(6));
    expect(sr29.map((item)=>item.questionNumber).toList(), <int>[44,46,48,49,50,52]);
    final expectedPages = <int,int>{44:11,46:12,48:12,49:13,50:13,52:14};
    for(final item in sr29) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(sr29.first.answerInHindi, contains('पाँच वर्ष'));
    expect(sr29[1].answerInHindi, 'विकल्प 2 — इंद्रनाथ मोदी');
    expect(sr29[2].answerInHindi, contains('दो वर्ष'));
    expect(sr29[3].answerInHindi, 'विकल्प 4 — राजस्थान विधानसभा सचिवालय के अधिकारी एवं कर्मचारी');
    expect(sr29[4].answerInHindi, contains('वैश्विक प्रतिस्पर्धी'));
    expect(sr29.last.answerInHindi, 'विकल्प 1 — 350 अरब डॉलर');

    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr29_rj_gk_q44_52_candidates.json')) as Map<String,dynamic>;
    final excluded = (raw['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(raw['source_question_count'], 7);
    expect(raw['candidate_count'], 6);
    expect(excluded, hasLength(1));
    expect(excluded.single['question_number'], 54);
    expect(excluded.single['final_answer_key_value'], '*');
    expect(excluded.single['deletion_status'], 'RPSC_OFFICIAL_FINAL_KEY_MARKED_DELETED');
    expect(excluded.single['options_hi'], hasLength(4));
  });


  test('SR-29 next Rajasthan GK priority candidates are mapped and final-key matched', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final numbers = <int>{59,64,65,67,68,69,70};
    final sr29 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      numbers.contains(item.questionNumber)).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{59:2,64:4,65:2,67:4,68:2,69:2,70:1};
    const expectedPages = <int,int>{59:16,64:18,65:18,67:18,68:19,69:19,70:19};
    expect(sr29, hasLength(7));
    expect(sr29.map((item)=>item.questionNumber).toList(), <int>[59,64,65,67,68,69,70]);
    for(final item in sr29) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(sr29.first.answerInHindi, 'विकल्प 2 — 15 व्यक्ति');
    expect(sr29[1].answerInHindi, 'विकल्प 4 — तुर्किये');
    expect(sr29[2].answerInHindi, 'विकल्प 2 — बारां');
    expect(sr29[3].answerInHindi, 'विकल्प 4 — वीरेन्द्र कुमार सैनी, हनुमानगढ़');
    expect(sr29[4].answerInHindi, 'विकल्प 2 — 9 केंद्रीय विद्यालय');
    expect(sr29[5].answerInHindi, contains('राजस्थान–29.98 GW'));
    expect(sr29.last.answerInHindi, contains('दोनों कथन असत्य'));
  });


  test('SR-29 Q81-Q90 municipality law questions are mapped, final-key matched and review-only', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-29-Q') && item.questionNumber >= 81 && item.questionNumber <= 90).toList()..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const keys = <int,int>{81:3,82:3,83:4,84:3,85:4,86:1,87:1,88:3,89:1,90:2};
    const pages = <int,int>{81:22,82:22,83:23,84:23,85:23,86:23,87:23,88:24,89:24,90:24};
    expect(rows, hasLength(10));
    expect(rows.map((x)=>x.questionNumber).toList(), <int>[81,82,83,84,85,86,87,88,89,90]);
    for(final item in rows) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.modelKeyOptionNumber, keys[item.questionNumber]);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, 'catalog.rajasthan_polity_and_administration_local_self_government_rajasthan_municipalities_act_2009');
      expect(item.pdfPage, pages[item.questionNumber]);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(rows.first.answerInHindi, 'विकल्प 3 — तीन माह');
    expect(rows[1].answerInHindi, 'विकल्प 3 — राज्य सरकार');
    expect(rows[2].answerInHindi, contains('पाँच सौ रुपये'));
    expect(rows[3].answerInHindi, 'विकल्प 3 — केवल एक वार्ड');
    expect(rows[4].answerInHindi, 'विकल्प 4 — नियम 19');
    expect(rows[5].answerInHindi, 'विकल्प 1 — उच्च न्यायालय');
    expect(rows[6].answerInHindi, 'विकल्प 1 — उस पर प्रभाव नहीं पड़ेगा');
    expect(rows[7].answerInHindi, 'विकल्प 3 — धारा 220');
    expect(rows[8].answerInHindi, 'विकल्प 1 — मुख्य नगरपालिका अधिकारी');
    expect(rows.last.answerInHindi, contains('धारा 62(1)'));
  });

  test('SR-29 Q91-Q100 municipality law questions are mapped and final-key matched', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-29-Q') && item.questionNumber >= 91 && item.questionNumber <= 100).toList()..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const keys = <int,int>{91:3,92:2,93:3,94:4,95:4,96:3,97:4,98:2,99:1,100:2};
    const pages = <int,int>{91:24,92:24,93:25,94:25,95:25,96:25,97:26,98:26,99:26,100:26};
    expect(rows, hasLength(10));
    expect(rows.map((x)=>x.questionNumber).toList(), <int>[91,92,93,94,95,96,97,98,99,100]);
    for(final item in rows) {
      expect(item.modelKeyOptionNumber, keys[item.questionNumber]);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, 'catalog.rajasthan_polity_and_administration_local_self_government_rajasthan_municipalities_act_2009');
      expect(item.pdfPage, pages[item.questionNumber]);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(rows.first.answerInHindi, 'विकल्प 3 — 13 वार्ड');
    expect(rows[1].answerInHindi, 'विकल्प 2 — संज्ञेय एवं जमानतीय');
    expect(rows[2].answerInHindi, 'विकल्प 3 — 20 प्रतिशत भूखण्ड');
    expect(rows[3].answerInHindi, 'विकल्प 4 — एक सप्ताह');
    expect(rows[4].answerInHindi, 'विकल्प 4 — 15 जनवरी');
    expect(rows[5].answerInHindi, 'विकल्प 3 — 7 दिन');
    expect(rows[6].answerInHindi, 'विकल्प 4 — नियम 6');
    expect(rows[7].answerInHindi, 'विकल्प 2 — राज्य सरकार');
    expect(rows[8].answerInHindi, 'विकल्प 1 — अध्यक्ष');
    expect(rows.last.answerInHindi, contains('धारा 108(b)'));
  });

  test('SR-29 Q101-Q110 municipality law questions are mapped and final-key matched', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-29-Q') && item.questionNumber >= 101 && item.questionNumber <= 110).toList()..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const keys = <int,int>{101:4,102:4,103:2,104:1,105:3,106:2,107:4,108:3,109:4,110:1};
    const pages = <int,int>{101:26,102:27,103:27,104:27,105:27,106:28,107:28,108:28,109:28,110:28};
    expect(rows, hasLength(10));
    expect(rows.map((x)=>x.questionNumber).toList(), <int>[101,102,103,104,105,106,107,108,109,110]);
    for(final item in rows) {
      expect(item.modelKeyOptionNumber, keys[item.questionNumber]);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, 'catalog.rajasthan_polity_and_administration_local_self_government_rajasthan_municipalities_act_2009');
      expect(item.pdfPage, pages[item.questionNumber]);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(rows.first.answerInHindi, 'विकल्प 4 — जिला कलेक्टर');
    expect(rows[1].answerInHindi, 'विकल्प 4 — 7 दिन');
    expect(rows[2].answerInHindi, 'विकल्प 2 — 7 दिन');
    expect(rows[3].answerInHindi, 'विकल्प 1 — राज्यपाल');
    expect(rows[4].answerInHindi, 'विकल्प 3 — एक वर्ष');
    expect(rows[5].answerInHindi, 'विकल्प 2 — मुख्य नगरपालिका अधिकारी');
    expect(rows[6].answerInHindi, 'विकल्प 4 — 7 दिनों के भीतर');
    expect(rows[7].answerInHindi, 'विकल्प 3 — मुख्य नगरपालिका अधिकारी');
    expect(rows[8].answerInHindi, 'विकल्प 4 — संबंधित जिला न्यायाधीश');
    expect(rows.last.answerInHindi, 'विकल्प 1 — साधारण सामान्य बैठक');
  });

  test('SR-29 Rajasthan-specific HRIDAY, PMAY-U and AMRUT candidates Q114-Q116 are included', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-29-Q') && item.questionNumber >= 114 && item.questionNumber <= 116).toList()..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const keys = <int,int>{114:1,115:2,116:4};
    const concepts = <int,String>{
      114:'catalog.rajasthan_economy_energy_and_infrastructure_urban_development_and_housing',
      115:'catalog.rajasthan_economy_energy_and_infrastructure_rajasthan_urban_housing_pmay_u',
      116:'catalog.rajasthan_economy_energy_and_infrastructure_amrut_2_0_water_supply',
    };
    expect(rows, hasLength(3));
    expect(rows.map((x)=>x.questionNumber).toList(), <int>[114,115,116]);
    for(final item in rows) {
      expect(item.modelKeyOptionNumber, keys[item.questionNumber]);
      expect(item.conceptId, concepts[item.questionNumber]);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.pdfPage, item.questionNumber == 114 ? 29 : 30);
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(rows.first.answerInHindi, 'विकल्प 1 — 1 शहर');
    expect(rows[1].answerInHindi, 'विकल्प 2 — ₹1.5 लाख प्रति आवास');
    expect(rows.last.answerInHindi, 'विकल्प 4 — वर्ष 2025–2026 तक');
  });


  test('SR-29 Q119 DAY-NULM candidate is mapped to Rajasthan urban livelihoods', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId == 'GK20DEC26-SR-29-Q119').toList();
    expect(rows, hasLength(1));
    final item = rows.single;
    expect(item.questionNumber, 119);
    expect(item.pdfPage, 31);
    expect(item.modelKeyOptionNumber, 3);
    expect(item.conceptId, 'catalog.rajasthan_economy_planning_and_development_day_nulm_urban_women_self_help_groups');
    expect(item.optionsHindi, hasLength(4));
    expect(item.optionsEnglish, hasLength(4));
    expect(item.answerInHindi, contains('स्वयं सहायता समूह'));
    expect(item.explanationHindi, contains('ऋण-सुविधा'));
    expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
    expect(item.reviewStatus, 'NEEDS_REVIEW');
    expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
    expect(item.liveDatabaseWrite, isFalse);
  });


  test('SR-30 Rajasthan GK candidates cover the selected priority sequence and preserve deleted questions', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-30-Q') &&
      item.subject.startsWith('राजस्थान')).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[1,2,3,4,5,6,7,8,9,13,14,15,17,18,19,20,21,22,23,25,26,27,28,33];
    const expectedKeys = <int,int>{
      1:2,2:4,3:1,4:1,5:4,6:2,7:2,8:4,9:3,
      13:4,14:4,15:4,17:1,18:4,19:3,20:2,21:3,22:4,23:1,
      25:2,26:2,27:1,28:3,33:2
    };
    const expectedPages = <int,int>{
      1:2,2:2,3:2,4:2,5:2,6:2,7:3,8:3,9:3,
      13:4,14:4,15:4,17:5,18:5,19:5,20:5,21:5,22:6,23:6,
      25:7,26:7,27:7,28:7,33:8
    };
    expect(rows, hasLength(24));
    expect(rows.map((x)=>x.questionNumber).toList(), expectedNumbers);
    for(final item in rows) {
      expect(item.examName, 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)');
      expect(item.examDate, '2023-07-30');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-30 — Sr. Teacher'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(rows.first.answerInHindi, 'विकल्प 2 — मल्लीनाथजी');
    expect(rows[1].answerInHindi, 'विकल्प 4 — जाम्भोजी');
    expect(rows[2].answerInHindi, contains('समाधीश्वर मंदिर'));
    expect(rows[3].answerInHindi, 'विकल्प 1 — किशनगढ़ स्कूल');
    expect(rows[4].answerInHindi, 'विकल्प 4 — गणगौर');
    expect(rows[5].answerInHindi, 'विकल्प 2 — 1 नवम्बर, 1956');
    expect(rows[6].answerInHindi, 'विकल्प 2 — भील');
    expect(rows[7].answerInHindi, 'विकल्प 4 — मेवात');
    expect(rows[8].answerInHindi, 'विकल्प 3 — सातवाँ संविधान संशोधन अधिनियम');
    expect(rows[9].answerInHindi, contains('सभी सही हैं'));
    expect(rows[10].answerInHindi, contains('स्वायत्त निकाय नहीं है'));
    expect(rows[11].answerInHindi, 'विकल्प 4 — देवेन्द्र भूषण गुप्ता');
    expect(rows[12].answerInHindi, contains('1967, 1977, 1980 और 1992'));
    expect(rows[13].answerInHindi, 'विकल्प 4 — राम राज्य परिषद');
    expect(rows[14].answerInHindi, 'विकल्प 3 — नीरज डांगी');
    expect(rows[15].answerInHindi, 'विकल्प 2 — 13 शहर');
    expect(rows[16].answerInHindi, 'विकल्प 3 — 342 ग्राम पंचायतें');
    expect(rows[17].answerInHindi, contains('प्रति पशु प्रति वर्ष'));
    expect(rows[18].answerInHindi, 'विकल्प 1 — JAM Excellence');
    expect(rows[19].answerInHindi, 'विकल्प 2 — खुशी नागदा');
    expect(rows[20].answerInHindi, 'विकल्प 2 — शिवांगी सारडा');
    expect(rows[21].answerInHindi, 'विकल्प 1 — दिल्ली वॉरियर्स');
    expect(rows[22].answerInHindi, 'विकल्प 3 — मुख्यमंत्री युवा संबल योजना');
    expect(rows.last.answerInHindi, 'विकल्प 2 — जंगजीत काजला');

    final q1to9 = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q1_9_candidates.json')) as Map<String,dynamic>;
    final q25to28 = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q25_28_candidates.json')) as Map<String,dynamic>;
    final deletedFirst = (q1to9['excluded_questions'] as List).cast<Map<String,dynamic>>();
    final deletedQ24 = (q25to28['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(deletedFirst.map((x)=>x['question_number']).toList(), <int>[11,12]);
    expect(deletedFirst.every((x)=>x['final_answer_key_value']=='*'), isTrue);
    expect(deletedFirst.every((x)=>(x['options_hi'] as List).length==4), isTrue);
    expect(deletedQ24, hasLength(1));
    expect(deletedQ24.single['question_number'], 24);
    expect(deletedQ24.single['final_answer_key_value'], '*');
    expect((deletedQ24.single['options_hi'] as List), hasLength(4));
  });


  test('SR-30 Rajasthan GK Q80-Q87 and Q96-Q100 loads 13 final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-30-Q') &&
            <int>{80, 81, 82, 83, 84, 85, 86, 87, 96, 97, 98, 99, 100}
                .contains(item.questionNumber))
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[80, 81, 82, 83, 84, 85, 86, 87, 96, 97, 98, 99, 100];
    const expectedKeys = <int, int>{
      80: 4, 81: 2, 82: 2, 83: 4, 84: 3, 85: 4, 86: 4,
      87: 4, 96: 4, 97: 1, 98: 3, 99: 3, 100: 2,
    };
    const expectedPages = <int, int>{
      80: 20, 81: 20, 82: 20, 83: 20, 84: 20, 85: 21, 86: 21,
      87: 21, 96: 23, 97: 23, 98: 23, 99: 23, 100: 23,
    };
    expect(rows, hasLength(13));
    expect(rows.map((item) => item.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)');
      expect(item.examDate, '2023-07-30');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf#page='));
      expect(item.sourceReference, startsWith('SR-30 — Sr. Teacher'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q80_87_q96_100_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 13);
    expect(raw['skipped_question_numbers'], <int>[88, 89, 90, 91, 92, 93, 95]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    final deleted = (raw['excluded_questions'] as List).cast<Map<String, dynamic>>();
    expect(deleted, hasLength(1));
    expect(deleted.single['question_number'], 94);
    expect(deleted.single['final_answer_key_value'], '*');
    expect(rows.last.questionNumber, 100);
    expect(rows.last.answerInHindi, 'विकल्प 2 — सलहदी तंवर');
  });

  test('SR-31 Rajasthan GK candidates match the RPSC final key and preserve deleted Q16', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-31-Q') && item.subject.startsWith('राजस्थान')).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,18,19,20,21,28];
    const expectedKeys = <int,int>{1:2,2:1,3:4,4:3,5:4,6:2,7:1,8:3,9:3,10:2,11:2,12:3,13:4,14:3,15:2,17:2,18:4,19:2,20:2,21:4,28:4};
    const expectedPages = <int,int>{1:2,2:2,3:2,4:2,5:3,6:3,7:3,8:3,9:3,10:4,11:4,12:4,13:4,14:4,15:5,17:5,18:5,19:5,20:6,21:6,28:8};
    expect(rows, hasLength(21));
    expect(rows.map((x)=>x.questionNumber).toList(), expectedNumbers);
    for(final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option)=>option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option)=>option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(rows.first.answerInHindi, 'विकल्प 2 — गरासिया जनजाति');
    expect(rows[1].answerInHindi, contains('पद्मनाभ'));
    expect(rows[2].answerInHindi, 'विकल्प 4 — वागड़ी');
    expect(rows[5].answerInHindi, 'विकल्प 2 — साबरमती नदी');
    expect(rows[6].answerInHindi, contains('तालछापर–चूरू'));
    expect(rows[9].answerInHindi, contains('राजसमन्द, करौली और धौलपुर'));
    expect(rows[13].conceptId, 'catalog.rajasthan_geography_climate_and_environment_rajasthan_state_environment_policy');
    expect(rows[14].answerInHindi, 'विकल्प 2 — सोना');
    expect(rows[18].answerInHindi, 'विकल्प 2 — सोरसन, खींचन और हमीरगढ़');
    expect(rows[19].answerInHindi, 'विकल्प 4 — जयपुर');
    expect(rows.last.answerInHindi, 'विकल्प 4 — ₹1,500 प्रतिमाह');
    final batch = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr31_rj_gk_q1_21_q28_candidates.json')) as Map<String,dynamic>;
    final deleted = (batch['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(deleted, hasLength(1));
    expect(deleted.single['question_number'], 16);
    expect(deleted.single['final_answer_key_value'], '*');
    expect((deleted.single['options_hi'] as List), hasLength(4));
    expect(batch['review_status'], 'NEEDS_REVIEW');

    expect(batch['live_database_write'], false);
  });

  test('SR-32 Rajasthan GK Q1-Q40 loads 29 final-key candidates; deleted and skipped questions stay out', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr32 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-32-Q') && item.subject.startsWith('राजस्थान')).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[1,2,3,4,5,6,7,8,9,11,12,13,15,16,17,18,19,20,21,26,28,29,33,34,36,37,38,39,40];
    const expectedKeys = <int,int>{
      1:3,2:1,3:3,4:2,5:3,6:1,7:4,8:4,9:2,11:1,12:3,13:2,15:1,
      16:3,17:2,18:2,19:4,20:3,21:2,26:3,28:2,29:1,33:3,34:4,
      36:3,37:2,38:1,39:4,40:2
    };
    const expectedPages = <int,int>{
      1:2,2:2,3:2,4:2,5:2,6:2,7:3,8:3,9:3,11:3,12:3,13:4,
      15:4,16:4,17:4,18:5,19:5,20:5,21:5,26:6,28:7,29:7,
      33:8,34:8,36:9,37:9,38:9,39:9,40:9
    };
    expect(sr32, hasLength(29));
    expect(sr32.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr32) {
      expect(item.examName, 'Assistant Town Planner (Town Planning Department) Comp. Exam - 2022 — GK & Concerned Subject');
      expect(item.examDate, '2023-06-16');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, false);
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
    }
    expect(sr32.any((item) => item.questionNumber == 14 || item.questionNumber == 10 || item.questionNumber == 22 || item.questionNumber == 23 || item.questionNumber == 24 || item.questionNumber == 25 || item.questionNumber == 27 || item.questionNumber == 30 || item.questionNumber == 31 || item.questionNumber == 32 || item.questionNumber == 35), isFalse);
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr32_rj_gk_q1_40_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 29);
    expect(raw['source_question_count'], 40);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    final excluded = (raw['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(excluded, hasLength(1));
    expect(excluded.single['question_number'], 14);
    expect(excluded.single['final_answer_key_value'], '*');
    expect(raw['deferred_priority_stage_2_question_numbers'], <int>[27,30,31,32]);
    expect(raw['skipped_question_numbers'], <int>[10,22,23,24,25,35]);
  });

  test('SR-33 Rajasthan GK Q1-Q40 loads 17 final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr33 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-33-Q') && item.subject.startsWith('राजस्थान')).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[2,13,15,18,19,20,21,23,24,26,32,33,34,35,36,39,40];
    const expectedKeys = <int,int>{
      2:3,13:3,15:1,18:3,19:4,20:4,21:4,23:2,24:4,
      26:4,32:2,33:3,34:2,35:3,36:4,39:2,40:3
    };
    const expectedPages = <int,int>{
      2:2,13:4,15:4,18:4,19:4,20:5,21:5,23:5,24:5,
      26:5,32:6,33:6,34:7,35:7,36:7,39:7,40:7
    };
    expect(sr33, hasLength(17));
    expect(sr33.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr33) {
      expect(item.examName, 'Assistant Engineer - Civil (Local Self Govt. Deptt.) Comp. Exam - 2022');
      expect(item.examDate, '2023-05-21');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-06-20');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/33.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-33 — Assistant Engineer'));
    }
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr33_rj_gk_q1_40_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 17);
    expect(raw['source_question_count'], 40);
    expect(raw['exam_total_question_count'], 120);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['skipped_question_numbers'], <int>[3,4,31]);
    expect(raw['deferred_priority_stage_2_question_numbers'], <int>[1,5,14,16,17,22,25,27,28,29,30,37]);
    expect(raw['deferred_science_priority_question_numbers'], <int>[6,7,8,9,10,11,12,38]);
  });

  test('SR-34 Rajasthan GK Q1-Q100 loads 42 final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr34 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-34-Q') && item.subject.startsWith('राजस्थान')).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[1,2,3,4,5,6,7,8,12,13,15,17,19,20,21,22,23,24,25,26,27,28,79,80,82,83,84,85,86,87,88,89,90,91,92,93,94,95,97,98,99,100];
    const expectedKeys = <int,int>{
      1:3,2:3,3:1,4:2,5:1,6:1,7:2,8:3,12:3,13:1,15:3,17:1,
      19:1,20:3,21:2,22:3,23:2,24:3,25:3,26:3,27:2,28:4,
      79:3,80:3,82:4,83:1,84:2,85:1,86:3,87:3,88:4,89:3,
      90:2,91:3,92:2,93:2,94:3,95:4,97:2,98:3,99:2,100:2
    };
    const expectedPages = <int,int>{
      1:2,2:2,3:2,4:2,5:2,6:2,7:2,8:3,12:4,13:5,15:5,17:6,
      19:6,20:6,21:6,22:7,23:7,24:7,25:7,26:7,27:7,28:8,
      79:20,80:20,82:21,83:21,84:21,85:21,86:21,87:21,
      88:22,89:22,90:22,91:22,92:22,93:22,94:22,95:23,
      97:23,98:23,99:23,100:23
    };
    expect(sr34, hasLength(42));
    expect(sr34.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr34) {
      expect(item.examName, 'Senior Physical Education Teacher (Sec. Edu. Dept.) Comp. Exam - 2022');
      expect(item.examDate, '2023-04-30');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-01-24');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/34.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-34 — Senior Physical Education Teacher'));
    }
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr34_rj_gk_q1_100_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 42);
    expect(raw['source_question_count'], 100);
    expect(raw['exam_total_question_count'], 100);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['skipped_question_numbers'], <int>[81,96]);
    final excluded = (raw['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(excluded, hasLength(1));
    expect(excluded.single['question_number'], 34);
    expect(excluded.single['final_answer_key_value'], '*');
    expect(raw['deferred_educational_psychology_question_numbers'], <int>[58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78]);
    expect((raw['deferred_priority_stage_2_question_numbers'] as List), hasLength(34));
  });

  test('SR-35 Rajasthan GK Q1-Q100 loads 45 official-final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr35 = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-35-Q') && item.subject.startsWith('राजस्थान')).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[1,2,3,4,5,6,7,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,26,27,28,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,95,96,97,98,99];
    const expectedKeys = <int,int>{
      1:3,2:3,3:1,4:1,5:2,6:4,7:1,10:1,11:1,12:4,13:2,14:3,
      16:4,17:3,18:1,19:2,20:1,21:2,22:1,23:2,24:4,25:1,
      26:1,27:2,28:3,79:2,80:1,81:3,82:2,83:4,84:2,85:2,
      86:3,87:2,88:4,89:1,90:4,91:3,92:1,93:1,95:2,96:3,
      97:1,98:2,99:4
    };
    const expectedPages = <int,int>{
      1:2,2:2,3:2,4:2,5:2,6:2,7:2,10:3,11:4,12:4,13:4,14:4,
      16:5,17:5,18:5,19:5,20:6,21:6,22:6,23:6,24:7,25:7,26:7,
      27:7,28:7,79:20,80:20,81:20,82:21,83:21,84:21,85:21,86:21,
      87:21,88:21,89:22,90:22,91:22,92:22,93:22,95:23,96:23,
      97:23,98:23,99:23
    };
    expect(sr35, hasLength(45));
    expect(sr35.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr35) {
      expect(item.examName, 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022');
      expect(item.examDate, '2023-07-30');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.rajasthan_'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/35.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-35 — Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022'));
    }
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr35_rj_gk_q1_100_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 45);
    expect(raw['source_question_count'], 100);
    expect(raw['exam_total_question_count'], 100);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['deferred_priority_stage_2_question_numbers'], <int>[8,9,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57]);
    expect(raw['deferred_educational_psychology_question_numbers'], <int>[58,59,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77]);
    final excluded = (raw['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(excluded.map((x) => x['question_number']).toList(), <int>[15,29,60,78,94,100]);
  });


  test('SR-30 Indian and World GK Q10-Q57 loads 29 final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr30Indian = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-30-Q') &&
      (item.conceptId.startsWith('catalog.indian_') || item.conceptId.startsWith('catalog.international_'))).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[10,16,29,30,31,32,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,50,51,52,53,54,55,56,57];
    const expectedKeys = <int,int>{
      10:2,16:2,29:4,30:1,31:2,32:2,34:4,35:4,36:2,37:3,
      38:3,39:2,40:3,41:1,42:1,43:1,44:3,45:1,46:1,47:2,
      48:3,50:3,51:4,52:4,53:3,54:4,55:2,56:3,57:3
    };
    const expectedPages = <int,int>{
      10:3,16:4,29:8,30:8,31:8,32:8,34:9,35:9,36:9,37:9,
      38:9,39:10,40:10,41:10,42:10,43:10,44:11,45:11,46:11,
      47:11,48:11,50:12,51:12,52:12,53:12,54:13,55:13,56:13,57:13
    };
    expect(sr30Indian, hasLength(29));
    expect(sr30Indian.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr30Indian) {
      expect(item.examName, 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)');
      expect(item.examDate, '2023-07-30');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-30 — Sr. Teacher'));
    }
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr30_indian_world_gk_q10_57_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 29);
    expect(raw['source_question_count'], 29);
    expect(raw['exam_total_question_count'], 100);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['deferred_question_numbers'].contains(49), isFalse);
  });


  test('SR-31 Food Safety Officer Q131-Q150 loads 20 official-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber >= 131 && item.questionNumber <= 150).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150];
    const expectedKeys = <int,int>{131:2, 132:4, 133:1, 134:2, 135:3, 136:4, 137:4, 138:3, 139:2, 140:2, 141:2, 142:1, 143:2, 144:3, 145:1, 146:1, 147:1, 148:2, 149:1, 150:2};
    const expectedPages = <int,int>{131:26, 132:26, 133:26, 134:26, 135:27, 136:27, 137:27, 138:27, 139:28, 140:28, 141:28, 142:28, 143:29, 144:29, 145:29, 146:29, 147:30, 148:30, 149:30, 150:30};
    expect(rows, hasLength(20));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q131_150_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 20);
    expect(raw['source_question_count'], 20);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-31 Food Safety Officer Q107-Q129 loads 23 official-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber >= 107 && item.questionNumber <= 129).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129];
    const expectedKeys = <int,int>{107:4, 108:1, 109:2, 110:1, 111:1, 112:4, 113:3, 114:4, 115:2, 116:2, 117:4, 118:3, 119:4, 120:3, 121:1, 122:2, 123:4, 124:4, 125:4, 126:2, 127:3, 128:3, 129:3};
    const expectedPages = <int,int>{107:21, 108:21, 109:21, 110:22, 111:22, 112:22, 113:22, 114:22, 115:23, 116:23, 117:23, 118:23, 119:23, 120:23, 121:25, 122:25, 123:25, 124:25, 125:25, 126:26, 127:26, 128:26, 129:26};
    expect(rows, hasLength(23));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q107_129_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 23);
    expect(raw['source_question_count'], 23);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-31 Food Safety Officer Q101-Q105 loads five official-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber >= 101 && item.questionNumber <= 105).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[101, 102, 103, 104, 105];
    const expectedKeys = <int,int>{101:2,102:4,103:2,104:3,105:4};
    expect(rows, hasLength(5));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, 20);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q101_105_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 5);
    expect(raw['source_question_count'], 5);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-31 Food Safety Officer Q80-Q100 loads 21 official-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber >= 80 && item.questionNumber <= 100).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100];
    const expectedKeys = <int,int>{80:3, 81:4, 82:2, 83:4, 84:3, 85:4, 86:1, 87:3, 88:1, 89:3, 90:4, 91:1, 92:1, 93:2, 94:1, 95:4, 96:2, 97:1, 98:1, 99:2, 100:2};
    const expectedPages = <int,int>{80:17, 81:17, 82:17, 83:18, 84:18, 85:18, 86:18, 87:18, 88:19, 89:19, 90:19, 91:19, 92:19, 93:19, 94:20, 95:20, 96:20, 97:20, 98:20, 99:20, 100:20};
    expect(rows, hasLength(21));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q80_100_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 21);
    expect(raw['source_question_count'], 21);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-31 Food Safety Officer Q73-Q79 loads seven official-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber >= 73 && item.questionNumber <= 79).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[73, 74, 75, 76, 77, 78, 79];
    const expectedKeys = <int,int>{73:3,74:3,75:3,76:4,77:1,78:1,79:4};
    const expectedPages = <int,int>{73:16,74:16,75:16,76:16,77:17,78:17,79:17};
    expect(rows, hasLength(7));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    expect(rows.singleWhere((item) => item.questionNumber == 78).answerReviewFlag, contains('DUPLICATE_OPTIONS'));
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q73_79_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 7);
    expect(raw['source_question_count'], 7);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-31 Food Safety Officer Q51-Q71 loads 21 official-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber >= 51 && item.questionNumber <= 71).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71];
    const expectedKeys = <int,int>{51:2, 52:2, 53:2, 54:2, 55:2, 56:1, 57:3, 58:2, 59:3, 60:3, 61:3, 62:1, 63:4, 64:4, 65:1, 66:1, 67:1, 68:4, 69:2, 70:1, 71:4};
    const expectedPages = <int,int>{51:12, 52:12, 53:12, 54:12, 55:12, 56:12, 57:12, 58:12, 59:12, 60:12, 61:12, 62:13, 63:13, 64:13, 65:14, 66:15, 67:15, 68:15, 69:15, 70:15, 71:16};
    expect(rows, hasLength(21));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q51_71_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 21);
    expect(raw['source_question_count'], 21);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-31 Food Safety Officer Q44-Q49 loads six official-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber >= 44 && item.questionNumber <= 49).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[44, 45, 46, 47, 48, 49];
    const expectedKeys = <int,int>{44:4,45:2,46:4,47:2,48:2,49:4};
    const expectedPages = <int,int>{44:11,45:11,46:11,47:11,48:11,49:12};
    expect(rows, hasLength(6));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q44_49_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 6);
    expect(raw['source_question_count'], 6);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-31 Food Safety Officer Q29-Q42 loads 14 official-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber >= 29 && item.questionNumber <= 42).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42];
    const expectedKeys = <int,int>{29:3, 30:3, 31:3, 32:1, 33:1, 34:3, 35:3, 36:2, 37:1, 38:4, 39:1, 40:3, 41:3, 42:3};
    const expectedPages = <int,int>{29:8, 30:8, 31:8, 32:9, 33:9, 34:9, 35:9, 36:10, 37:10, 38:10, 39:10, 40:10, 41:10, 42:10};
    expect(rows, hasLength(14));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q29_42_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 14);
    expect(raw['source_question_count'], 14);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-30 Q58-Q79 loads 22 bilingual Indian GK and Education Psychology review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-30-Q') &&
      item.questionNumber >= 58 && item.questionNumber <= 79).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79];
    const expectedKeys = <int,int>{58:3, 59:3, 60:2, 61:2, 62:4, 63:1, 64:2, 65:4, 66:3, 67:2, 68:1, 69:4, 70:2, 71:1, 72:4, 73:4, 74:3, 75:1, 76:3, 77:2, 78:3, 79:3};
    expect(rows, hasLength(22));
    expect(rows.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in rows) {
      expect(item.examName, 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)');
      expect(item.examDate, '2023-07-30');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, isEmpty);
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.canonicalMappingStatus, contains('SUBTOPIC_REVIEW_PENDING'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-30 — Sr. Teacher'));
      expect(item.pdfPage, item.questionNumber == 58 ? 13 : 0);
      if (item.questionNumber > 58) {
        expect(item.sourceReference, contains('PDF पृष्ठ सत्यापन लंबित'));
      }
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr30_other_section_q58_79_candidates.json',
    )) as Map<String,dynamic>;
    expect(raw['candidate_count'], 22);
    expect(raw['source_question_count'], 22);
    expect(raw['exam_total_question_count'], 100);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-29 Indian and World GK Q43-Q120 loads 30 final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr29Indian = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      item.conceptId.startsWith('catalog.indian_') ||
      item.candidateId.startsWith('GK20DEC26-SR-29-Q') &&
      item.conceptId.startsWith('catalog.international_')).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[43,45,47,51,53,55,56,57,58,60,61,62,63,66,71,72,73,74,75,76,77,78,79,80,111,112,113,117,118,120];
    const expectedKeys = <int,int>{
      43:4,45:1,47:2,51:3,53:4,55:1,56:1,57:4,58:3,60:2,
      61:4,62:3,63:2,66:1,71:1,72:4,73:2,74:4,75:3,76:3,
      77:2,78:1,79:3,80:1,111:2,112:1,113:2,117:1,118:3,120:2
    };
    const expectedPages = <int,int>{
      43:11,45:11,47:12,51:13,53:14,55:15,56:15,57:16,58:16,60:17,
      61:17,62:17,63:17,66:18,71:20,72:20,73:20,74:20,75:21,76:21,
      77:21,78:21,79:22,80:22,111:29,112:29,113:29,117:30,118:31,120:31
    };
    expect(sr29Indian, hasLength(30));
    expect(sr29Indian.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr29Indian) {
      expect(item.examName, 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others');
      expect(item.examDate, '2025-03-23');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-29 — RPSC Revenue Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr29_indian_world_gk_q43_120_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 30);
    expect(raw['source_question_count'], 30);
    expect(raw['exam_total_question_count'], 120);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['deferred_question_numbers'], expectedNumbers);
    final excluded = (raw['excluded_questions'] as List).cast<Map<String,dynamic>>();
    expect(excluded, hasLength(1));
    expect(excluded.single['question_number'], 54);
    expect(excluded.single['final_answer_key_value'], '*');
  });


  test('SR-31 Indian and World GK Q22-Q27 loads six final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr31Indian = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-31-Q') &&
      item.questionNumber != 6 &&
      (item.conceptId.startsWith('catalog.indian_') ||
       item.conceptId.startsWith('catalog.international_'))).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[22,23,24,25,26,27];
    const expectedKeys = <int,int>{22:1,23:3,24:4,25:3,26:1,27:2};
    const expectedPages = <int,int>{22:6,23:6,24:7,25:7,26:7,27:7};
    expect(sr31Indian, hasLength(6));
    expect(sr31Indian.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr31Indian) {
      expect(item.examName, 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022');
      expect(item.examDate, '2023-06-27');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-31 — Food Safety Officer'));
    }
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr31_indian_world_gk_q22_27_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 6);
    expect(raw['source_question_count'], 6);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['deferred_question_numbers'], <int>[22,23,24,25,26,27]);
  });


  test('SR-32 Indian and World GK Q27-Q32 loads four final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr32Indian = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-32-Q') &&
      (item.conceptId.startsWith('catalog.indian_') ||
       item.conceptId.startsWith('catalog.international_'))).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[27,30,31,32];
    const expectedKeys = <int,int>{27:2,30:1,31:2,32:2};
    const expectedPages = <int,int>{27:7,30:7,31:8,32:8};
    expect(sr32Indian, hasLength(4));
    expect(sr32Indian.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr32Indian) {
      expect(item.examName, 'Assistant Town Planner (Town Planning Department) Comp. Exam - 2022 — GK & Concerned Subject');
      expect(item.examDate, '2023-06-16');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-06-24');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/32.gk.pdf'));
      expect(item.sourceReference, startsWith('SR-32 — Assistant Town Planner'));
    }
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr32_indian_world_gk_q27_32_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 4);
    expect(raw['source_question_count'], 4);
    expect(raw['exam_total_question_count'], 150);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['deferred_question_numbers'], expectedNumbers);
  });


  test('SR-33 Indian and World GK Q1-Q37 loads 12 final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr33Indian = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-33-Q') &&
      item.questionNumber != 6 &&
      (item.conceptId.startsWith('catalog.indian_') ||
       item.conceptId.startsWith('catalog.international_'))).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedNumbers = <int>[1,5,14,16,17,22,25,27,28,29,30,37];
    const expectedKeys = <int,int>{
      1:3,5:2,14:1,16:3,17:3,22:4,25:2,27:3,28:4,29:3,30:3,37:2
    };
    const expectedPages = <int,int>{
      1:2,5:2,14:4,16:4,17:4,22:5,25:5,27:5,28:6,29:6,30:6,37:7
    };
    expect(sr33Indian, hasLength(12));
    expect(sr33Indian.map((x) => x.questionNumber).toList(), expectedNumbers);
    for (final item in sr33Indian) {
      expect(item.examName, 'Assistant Engineer - Civil (Local Self Govt. Deptt.) Comp. Exam - 2022');
      expect(item.examDate, '2023-05-21');
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.pdfPage, expectedPages[item.questionNumber]);
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-06-20');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/33.%20gk.pdf'));
      expect(item.sourceReference, startsWith('SR-33 — Assistant Engineer'));
    }
    final raw = jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr33_indian_world_gk_q1_37_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'], 12);
    expect(raw['source_question_count'], 12);
    expect(raw['exam_total_question_count'], 120);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['deferred_question_numbers'], expectedNumbers);
  });



  test('SR-33 Science and Technology Q6 loads a Hindi capacitor candidate with final-key answer', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr33Science = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-33-Q') &&
      item.questionNumber == 6).toList();

    expect(sr33Science, hasLength(1));
    final item = sr33Science.single;
    expect(item.subject, 'भारत सामान्य अध्ययन');
    expect(item.topic, 'विज्ञान एवं प्रौद्योगिकी');
    expect(item.subtopic, 'भौतिक एवं रासायनिक विज्ञान');
    expect(item.conceptId, 'catalog.indian_science_physical_chemical');
    expect(item.questionTextHindi, contains('कैपेसिटर'));
    expect(item.optionsHindi, hasLength(4));
    expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
    expect(item.optionsEnglish, hasLength(4));
    expect(item.modelKeyOptionNumber, 1);
    expect(item.answerInHindi, 'विकल्प 1 — विद्युत आवेश को संग्रहित करना।');
    expect(item.explanationHindi, contains('विद्युत क्षेत्र'));
    expect(item.pdfPage, 2);
    expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-06-20');
    expect(item.answerReviewFlag, 'ORIGINAL_PAGE_IMAGE_VISUAL_QA_PENDING');
    expect(item.reviewStatus, 'NEEDS_REVIEW');
    expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
    expect(item.liveDatabaseWrite, isFalse);
    expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/33.%20gk.pdf#page=2'));
    expect(item.sourceReference, startsWith('SR-33 — Assistant Engineer'));
  });

  test('RPSC JLO Paper-IV loads 75 Hindi and 75 English review candidates with Hindi explanations', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final jlo = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-JLO-P4-Q'))
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));

    expect(jlo, hasLength(150));
    expect(jlo.map((item) => item.candidateId).toSet(), hasLength(150));
    expect(jlo.map((item) => item.questionNumber).toSet(),
        Set<int>.from(List<int>.generate(150, (index) => index + 1)));
    expect(jlo.where((item) => item.subject == 'Hindi'), hasLength(75));
    expect(jlo.where((item) => item.subject == 'English'), hasLength(75));
    for (final item in jlo) {
      expect(item.examName,
          'RPSC Junior Legal Officer (Jaipur Development Authority Department) Competitive Examination 2025');
      expect(item.examYear, 2025);
      expect(item.examDate, '2026-07-27');
      expect(item.paperName, contains('Paper-IV'));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, inInclusiveRange(1, 4));
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.'));
      expect(item.pdfPage, inInclusiveRange(
          item.questionNumber <= 75 ? 2 : 12,
          item.questionNumber <= 75 ? 11 : 23));
      expect(item.answerKeyStatus, 'MODEL_KEY_ONLY_FINAL_KEY_NOT_LOCATED');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane,
          'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
      expect(item.sourcePdfUrl,
          startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/manual-paper-intake/%20rpsc%20hindi%20english.pdf#page='));
      expect(item.sourceReference, contains('RPSC Junior Legal Officer'));
    }

    final hindiQuestion = jlo.firstWhere((item) => item.questionNumber == 1);
    expect(hindiQuestion.subject, 'Hindi');
    expect(hindiQuestion.originalQuestionTextEnglish, isNull);
    expect(hindiQuestion.optionsEnglish, isEmpty);

    final englishQuestion = jlo.firstWhere((item) => item.questionNumber == 76);
    expect(englishQuestion.subject, 'English');
    expect(englishQuestion.originalQuestionTextEnglish,
        contains('Transform the given sentence into active voice'));
    expect(englishQuestion.optionsEnglish, hasLength(4));
    expect(englishQuestion.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
    expect(englishQuestion.answerReviewFlag,
        'BILINGUAL_TRANSLATION_AND_KEY_REVIEW_PENDING');

    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/rpsc_jlo_2025_paper_iv_hindi_english_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 150);
    expect(raw['source_question_count'], 150);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['previous_year_paper_lane'],
        'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
  });

  test('SR-34 Indian and World GK Q29-Q58 loads 27 Hindi final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr34 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-34-Q') &&
            item.conceptId.startsWith('catalog.indian_'))
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      29: 4, 30: 4, 31: 1, 32: 2, 33: 1,
      35: 3, 36: 2, 38: 4, 39: 3, 40: 1,
      41: 4, 42: 3, 43: 2, 44: 1, 45: 4,
      46: 2, 47: 3, 48: 4, 49: 2, 50: 4,
      52: 2, 53: 3, 54: 4, 55: 3, 56: 3, 57: 2, 58: 1,
    };
    expect(sr34, hasLength(27));
    expect(sr34.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr34) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_'));
      expect(item.pdfPage, inInclusiveRange(8, 15));
      expect(item.sourceReference, startsWith('SR-34 — Senior Physical Education Teacher'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/34.%20gk.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-01-24');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    final q57 = sr34.singleWhere((item) => item.questionNumber == 57);
    expect(q57.questionTextHindi, contains('अनुच्छेद 1'));
    expect(q57.optionsHindi.map((option) => option.text).toList(), <String>[
      'केवल I सत्य है।',
      'I तथा II दोनों सत्य हैं।',
      'I तथा III दोनों सत्य हैं।',
      'I, II तथा III सभी सत्य हैं।',
    ]);
    final q58 = sr34.singleWhere((item) => item.questionNumber == 58);
    expect(q58.questionTextHindi, contains('अध्याय-10'));
    expect(q58.optionsHindi.map((option) => option.text).toList(), <String>[
      'A(ii), B(iv), C(iii), D(i)',
      'A(iii), B(iv), C(ii), D(i)',
      'A(iv), B(ii), C(i), D(iii)',
      'A(ii), B(iv), C(i), D(iii)',
    ]);
    expect(sr34.any((item) => item.questionNumber == 34), isFalse);
    expect(sr34.any((item) => item.questionNumber == 37), isFalse);
    expect(sr34.any((item) => item.questionNumber == 51), isFalse);
    expect(sr34.any((item) => item.questionNumber == 57), isTrue);
    expect(sr34.any((item) => item.questionNumber == 58), isTrue);
    expect(sr34.any((item) => item.questionNumber == 9), isFalse);
    expect(sr34.any((item) => item.questionNumber == 10), isFalse);
    expect(sr34.any((item) => item.questionNumber == 11), isFalse);
    expect(sr34.any((item) => item.questionNumber == 14), isFalse);
    expect(sr34.any((item) => item.questionNumber == 16), isFalse);
    expect(sr34.any((item) => item.questionNumber == 18), isFalse);
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr34_indian_world_gk_q29_57_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['candidate_count'], 27);
    expect(raw['source_question_count'], 30);
    expect(raw['skipped_question_numbers'], <int>[9, 10, 11, 14, 16, 18, 37, 51]);
    final manifest = raw['source_manifest'] as Map<String, dynamic>;
    expect(manifest['final_key_match'], 'ALL_27_CANDIDATE_OPTIONS_MATCH_OFFICIAL_RPSC_FINAL_KEY_TEXT');
  });



  test('SR-34 Educational Psychology Q59-Q78 loads 20 Hindi final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-34-Q') &&
            item.subject == 'Education Psychology')
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      59: 4, 60: 2, 61: 2, 62: 1, 63: 1,
      64: 2, 65: 3, 66: 2, 67: 1, 68: 1,
      69: 2, 70: 3, 71: 3, 72: 3, 73: 4,
      74: 3, 75: 3, 76: 1, 77: 3, 78: 3,
    };
    expect(rows, hasLength(20));
    expect(rows.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in rows) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((option) => option.text.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.subject, 'Education Psychology');
      expect(item.pdfPage, inInclusiveRange(16, 19));
      expect(item.sourceReference, startsWith('SR-34 — Senior Physical Education Teacher'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/34.%20gk.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2025-01-24');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr34_educational_psychology_q59_78_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 20);
    expect(raw['source_question_count'], 20);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });

  test('SR-35 Indian GK Q8 and Q30-Q57 loads 28 Hindi final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr35 = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-35-IND-Q'))
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      8: 4, 30: 1, 31: 1, 32: 4, 34: 4, 35: 4, 36: 4,
      37: 1, 38: 4, 39: 1, 40: 1, 41: 3, 42: 2, 43: 3,
      44: 3, 45: 2, 46: 4, 47: 3, 48: 1, 49: 4, 50: 2,
      51: 2, 52: 4, 53: 1, 54: 3, 55: 1, 56: 3, 57: 2,
    };
    expect(sr35, hasLength(28));
    expect(
      sr35.every((item) =>
          item.candidateId.startsWith('GK20DEC26-SR-35-IND-Q')),
      isTrue,
    );
    expect(sr35.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in sr35) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.conceptId, startsWith('catalog.indian_'));
      expect(item.pdfPage, inInclusiveRange(3, 13));
      expect(item.sourceReference, startsWith('SR-35 — Sr. Teacher'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/35.%20gk.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(sr35.any((item) => item.questionNumber == 9), isFalse);
    expect(sr35.any((item) => item.questionNumber == 33), isFalse);
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr35_indian_world_gk_q8_q30_57_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 28);
    expect(raw['source_question_count'], 30);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['skipped_question_numbers'], <int>[9, 33]);
  });

  test('SR-36 GK and Education Psychology Q1-Q23 loads Hindi final-key candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-36-Q') && item.questionNumber <= 23)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      1: 3, 2: 3, 3: 1, 4: 3, 5: 2, 6: 1, 7: 3, 8: 2,
      9: 2, 10: 2, 11: 4, 12: 3, 13: 2, 14: 1, 15: 3,
      16: 4, 17: 2, 18: 1, 19: 3, 20: 2, 21: 3, 22: 2, 23: 2,
    };
    expect(rows, hasLength(23));
    expect(rows.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in rows) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(2, 5));
      expect(item.sourceReference, startsWith('SR-36 — Sr. Teacher'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    final q10 = rows.singleWhere((item) => item.questionNumber == 10);
    final q21 = rows.singleWhere((item) => item.questionNumber == 21);
    expect(q10.canonicalMappingStatus, contains('SUBTOPIC_REVIEW_PENDING'));
    expect(q21.canonicalMappingStatus, contains('SUBTOPIC_REVIEW_PENDING'));
    expect(q10.topicLookupId, startsWith('local-review:'));
    expect(q21.topicLookupId, startsWith('local-review:'));
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr36_q1_23_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 23);
    expect(raw['source_question_count'], 100);
    expect(raw['deferred_question_numbers'], <int>[]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });


  test('SR-36 GK and Education Psychology Q71-Q100 loads Hindi final-key candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-36-Q') &&
            item.questionNumber >= 71 && item.questionNumber <= 100)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      71: 4, 72: 2, 73: 1, 74: 4, 75: 1, 76: 3, 77: 2, 78: 1,
      79: 3, 80: 4, 81: 3, 82: 2, 83: 2, 84: 1, 85: 3, 86: 1,
      87: 2, 88: 2, 89: 1, 90: 1, 91: 1, 92: 3, 93: 2, 94: 4,
      95: 1, 96: 1, 97: 4, 98: 1, 99: 1, 100: 2,
    };
    expect(rows, hasLength(30));
    expect(rows.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in rows) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(18, 23));
      expect(item.sourceReference, startsWith('SR-36 — Sr. Teacher'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    expect(rows.where((item) => item.conceptId.isEmpty), hasLength(21));
    expect(rows.where((item) => item.questionNumber == 80).single.canonicalMappingStatus, contains('SUBTOPIC_REVIEW_PENDING'));
    final psychology = rows.where((item) => item.questionNumber >= 81).toList();
    expect(psychology, hasLength(20));
    expect(psychology.every((item) => item.subject == 'Education Psychology'), isTrue);
    expect(psychology.every((item) => item.topicLookupId.startsWith('local-review:')), isTrue);
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr36_q71_100_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 30);
    expect(raw['source_question_count'], 100);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });

  test('SR-36 GK and Education Psychology Q57-Q70 loads Hindi final-key candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-36-Q') &&
            item.questionNumber >= 57 && item.questionNumber <= 70)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      57: 2, 58: 4, 59: 2, 60: 3, 61: 3, 62: 1, 63: 4,
      64: 1, 65: 3, 66: 1, 67: 1, 68: 2, 69: 1, 70: 2,
    };
    expect(rows, hasLength(14));
    expect(rows.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in rows) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(14, 17));
      expect(item.sourceReference, startsWith('SR-36 — Sr. Teacher'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    const localOnly = <int>[58, 60, 61, 62, 63, 64, 65, 66];
    for (final q in localOnly) {
      final item = rows.singleWhere((item) => item.questionNumber == q);
      expect(item.conceptId, isEmpty);
      expect(item.canonicalMappingStatus, contains('SUBTOPIC_REVIEW_PENDING'));
      expect(item.topicLookupId, startsWith('local-review:'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr36_q57_70_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 14);
    expect(raw['source_question_count'], 100);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });

  test('SR-36 GK and Education Psychology Q35-Q56 loads Hindi final-key candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-36-Q') &&
            item.questionNumber >= 35 && item.questionNumber <= 56)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      35: 1, 36: 2, 37: 1, 38: 4, 39: 3, 40: 3, 41: 2, 42: 4,
      43: 4, 44: 1, 45: 4, 46: 4, 47: 4, 48: 4, 49: 3, 50: 1,
      51: 4, 52: 3, 53: 3, 54: 3, 55: 1, 56: 3,
    };
    expect(rows, hasLength(22));
    expect(rows.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in rows) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(9, 13));
      expect(item.sourceReference, startsWith('SR-36 — Sr. Teacher'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    const localOnly = <int>[35, 36, 37, 38, 40, 41, 45, 47, 48, 49, 50, 51, 52, 53, 54, 56];
    for (final q in localOnly) {
      final item = rows.singleWhere((item) => item.questionNumber == q);
      expect(item.conceptId, isEmpty);
      expect(item.canonicalMappingStatus, contains('SUBTOPIC_REVIEW_PENDING'));
      expect(item.topicLookupId, startsWith('local-review:'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr36_q35_56_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 22);
    expect(raw['source_question_count'], 100);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });

  test('SR-36 GK and Education Psychology Q24-Q34 loads Hindi final-key candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-36-Q') &&
            item.questionNumber >= 24 && item.questionNumber <= 34)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      24: 4, 25: 4, 26: 1, 27: 4, 28: 2, 29: 2,
      30: 1, 31: 3, 32: 1, 33: 3, 34: 3,
    };
    expect(rows, hasLength(11));
    expect(rows.map((item) => item.questionNumber).toSet(), expectedKeys.keys.toSet());
    for (final item in rows) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(6, 8));
      expect(item.sourceReference, startsWith('SR-36 — Sr. Teacher'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    for (final q in <int>[27, 28, 34]) {
      final item = rows.singleWhere((item) => item.questionNumber == q);
      expect(item.canonicalMappingStatus, contains('SUBTOPIC_REVIEW_PENDING'));
      expect(item.topicLookupId, startsWith('local-review:'));
    }
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr36_q24_34_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 11);
    expect(raw['source_question_count'], 100);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
  });

  test('SR-37 Hospital Care Taker Q1-Q37 loads Hindi official-final-key review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items
        .where((item) => item.candidateId.startsWith('GK20DEC26-SR-37-Q') && item.questionNumber <= 37)
        .toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int, int>{
      1: 2, 2: 2, 3: 3, 4: 3, 5: 2, 6: 2, 7: 2, 8: 4, 9: 1, 10: 4,
      11: 2, 12: 2, 13: 1, 14: 3, 15: 3, 16: 2, 17: 1, 18: 2, 19: 2, 20: 2,
      21: 2, 22: 3, 23: 1, 24: 2, 25: 3, 26: 2, 27: 2, 28: 4, 29: 2, 30: 3,
      31: 3, 32: 3, 33: 2, 34: 3, 35: 4, 36: 3, 37: 2,
    };
    expect(rows, hasLength(37));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(37, (index) => index + 1)));
    for (final item in rows) {
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.originalQuestionTextEnglish, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.optionsHindi.every((option) => option.key.isNotEmpty && option.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
      expect(item.modelKeyOptionNumber, expectedKeys[item.questionNumber]);
      expect(item.answerInHindi, isNotEmpty);
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, inInclusiveRange(2, 10));
      expect(item.sourceReference, startsWith('SR-37 — Hospital Care Taker'));
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
    final q1 = rows.singleWhere((item) => item.questionNumber == 1);
    expect(q1.answerReviewFlag, contains('OFFICIAL_KEY_OPTION_2_CONFLICTS'));
    expect(q1.canonicalMappingStatus, contains('SUBTOPIC_REVIEW_PENDING'));
    expect(q1.topicLookupId, startsWith('local-review:'));
    expect(rows.where((item) => item.conceptId.isEmpty), hasLength(26));
    final raw = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/gk_20_dec_2026_sr37_q1_40_candidates.json',
    )) as Map<String, dynamic>;
    expect(raw['candidate_count'], 37);
    expect(raw['source_question_count'], 150);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['excluded_question_numbers'], <int>[150]);
    expect(raw['source_manifest']['excluded_question_numbers'], <int>[150]);
    expect(raw['review_status'], 'NEEDS_REVIEW');
    expect(raw['live_database_write'], false);
    expect(raw['source_manifest']['excluded_question_numbers'], <int>[150]);
  });


  test('SR-37 Hospital Care Taker Q38-Q53 loads final-key Hindi health management questions', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-37-Q') && item.questionNumber >= 38 && item.questionNumber <= 53).toList()
      ..sort((a, b) => a.questionNumber.compareTo(b.questionNumber));
    const expectedKeys = <int,int>{
      38:4,39:2,40:3,41:1,42:3,43:2,44:4,45:4,
      46:1,47:4,48:1,49:2,50:1,51:2,52:2,53:2,
    };
    expect(rows, hasLength(16));
    expect(rows.map((x)=>x.questionNumber).toSet(), expectedKeys.keys.toSet());
    for(final item in rows){
      expect(item.optionsHindi,hasLength(4));
      expect(item.optionsEnglish,hasLength(4));
      expect(item.questionTextHindi,isNotEmpty);
      expect(item.answerInHindi,isNotEmpty);
      expect(item.explanationHindi,isNotEmpty);
      expect(item.modelKeyOptionNumber,expectedKeys[item.questionNumber]);
      expect(item.pdfPage,inInclusiveRange(10,12));
      expect(item.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-10-17');
      expect(item.reviewStatus,'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite,isFalse);
      expect(item.topicLookupId,startsWith('local-review:'));
    }
    final q50=rows.singleWhere((x)=>x.questionNumber==50);
    expect(q50.answerReviewFlag,contains('STANDARD_STATISTICS_DEFINITION'));
    expect(q50.canonicalMappingStatus,contains('SUBTOPIC_REVIEW_PENDING'));
    expect(q50.topicLookupId,startsWith('local-review:'));
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr37_q38_53_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],16);
    expect(raw['deferred_question_numbers'], isEmpty);
  });

  test('SR-37 Hospital Care Taker Q54-Q58 loads final-key Hindi management questions', () async {
    final items=await LocalPreviousPaperCandidates.loadAll();
    final rows=items.where((x)=>x.candidateId.startsWith('GK20DEC26-SR-37-Q') && x.questionNumber>=54 && x.questionNumber<=58).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expected=<int,int>{54:3,55:1,56:1,57:1,58:2};
    expect(rows,hasLength(5));
    for(final x in rows){
      expect(x.optionsHindi,hasLength(4));
      expect(x.optionsEnglish,hasLength(4));
      expect(x.modelKeyOptionNumber,expected[x.questionNumber]);
      expect(x.explanationHindi,isNotEmpty);
      expect(x.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-10-17');
      expect(x.pdfPage,13);
      expect(x.topicLookupId,startsWith('local-review:'));
    }
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr37_q54_58_candidates.json')) as Map<String,dynamic>;
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['excluded_question_numbers'],<int>[150]);
  });

  test('SR-37 Hospital Care Taker Q59-Q89 loads final-key Hindi hospital management questions', () async {
    final items=await LocalPreviousPaperCandidates.loadAll();
    final rows=items.where((x)=>x.candidateId.startsWith('GK20DEC26-SR-37-Q') && x.questionNumber>=59 && x.questionNumber<=89).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expected=<int,int>{
      59:4,60:4,61:4,62:3,63:3,64:4,65:1,66:2,67:3,68:4,
      69:2,70:3,71:2,72:1,73:3,74:4,75:1,76:1,77:4,78:1,
      79:2,80:3,81:2,82:1,83:1,84:2,85:3,86:3,87:3,88:2,89:2,
    };
    expect(rows,hasLength(31));
    expect(rows.map((x)=>x.questionNumber).toSet(),expected.keys.toSet());
    for(final x in rows){
      expect(x.optionsHindi,hasLength(4));
      expect(x.optionsEnglish,hasLength(4));
      expect(x.modelKeyOptionNumber,expected[x.questionNumber]);
      expect(x.explanationHindi,isNotEmpty);
      expect(x.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-10-17');
      expect(x.reviewStatus,'NEEDS_REVIEW');
      expect(x.liveDatabaseWrite,isFalse);
      expect(x.topicLookupId,startsWith('local-review:'));
    }
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr37_q59_89_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],31);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['excluded_question_numbers'],<int>[150]);
  });


  test('SR-37 Hospital Care Taker Q90-Q100 loads final-key Hindi hospital management candidates', () async {
    final items=await LocalPreviousPaperCandidates.loadAll();
    final rows=items.where((x)=>x.candidateId.startsWith('GK20DEC26-SR-37-Q') && x.questionNumber>=90 && x.questionNumber<=100).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expected=<int,int>{90:2,91:4,92:2,93:4,94:1,95:1,96:2,97:2,98:1,99:1,100:4};
    expect(rows,hasLength(11));
    expect(rows.map((x)=>x.questionNumber).toSet(),expected.keys.toSet());
    for(final x in rows){
      expect(x.optionsHindi,hasLength(4));
      expect(x.optionsEnglish,hasLength(4));
      expect(x.modelKeyOptionNumber,expected[x.questionNumber]);
      expect(x.answerInHindi,isNotEmpty);
      expect(x.explanationHindi,isNotEmpty);
      expect(x.pdfPage,inInclusiveRange(20,21));
      expect(x.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-10-17');
      expect(x.reviewStatus,'NEEDS_REVIEW');
      expect(x.liveDatabaseWrite,isFalse);
      expect(x.topicLookupId,startsWith('local-review:'));
    }
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr37_q90_100_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],11);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['excluded_question_numbers'],<int>[150]);
  });

  test('SR-37 Hospital Care Taker Q101-Q105 loads final-key Hindi management candidates', () async {
    final items=await LocalPreviousPaperCandidates.loadAll();
    final rows=items.where((x)=>x.candidateId.startsWith('GK20DEC26-SR-37-Q') && x.questionNumber>=101 && x.questionNumber<=105).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expected=<int,int>{101:1,102:2,103:1,104:4,105:2};
    expect(rows,hasLength(5));
    expect(rows.first.explanationHindi,contains('HVAC का पूरा नाम'));
    expect(rows.map((x)=>x.questionNumber).toSet(),expected.keys.toSet());
    for(final x in rows){
      expect(x.optionsHindi,hasLength(4));
      expect(x.optionsEnglish,hasLength(4));
      expect(x.modelKeyOptionNumber,expected[x.questionNumber]);
      expect(x.answerInHindi,isNotEmpty);
      expect(x.explanationHindi,isNotEmpty);
      expect(x.pdfPage,22);
      expect(x.sourceReference,contains('PDF पृष्ठ 22'));
      expect(x.sourcePdfUrl,endsWith('#page=22'));
      expect(x.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-10-17');
      expect(x.reviewStatus,'NEEDS_REVIEW');
      expect(x.liveDatabaseWrite,isFalse);
      expect(x.topicLookupId,startsWith('local-review:'));
    }
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr37_q101_105_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],5);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['excluded_question_numbers'],<int>[150]);
  });

  test('SR-37 Hospital Care Taker Q106-Q115 loads final-key Hindi management candidates', () async {
    final items=await LocalPreviousPaperCandidates.loadAll();
    final rows=items.where((x)=>x.candidateId.startsWith('GK20DEC26-SR-37-Q') && x.questionNumber>=106 && x.questionNumber<=115).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expected=<int,int>{106:2,107:3,108:1,109:3,110:3,111:3,112:4,113:4,114:2,115:2};
    expect(rows,hasLength(10));
    expect(rows.map((x)=>x.questionNumber).toSet(),expected.keys.toSet());
    for(final x in rows){
      expect(x.optionsHindi,hasLength(4));
      expect(x.optionsEnglish,hasLength(4));
      expect(x.modelKeyOptionNumber,expected[x.questionNumber]);
      expect(x.answerInHindi,isNotEmpty);
      expect(x.explanationHindi,isNotEmpty);
      expect(x.pdfPage,inInclusiveRange(23,24));
      expect(x.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-10-17');
      expect(x.reviewStatus,'NEEDS_REVIEW');
      expect(x.liveDatabaseWrite,isFalse);
      expect(x.topicLookupId,startsWith('local-review:'));
    }
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr37_q106_115_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],10);
    expect(raw['deferred_question_numbers'], isEmpty);
    expect(raw['excluded_question_numbers'],<int>[150]);
  });


  test('SR-37 Hospital Care Taker Q116-Q149 loads final-key Hindi hospital management candidates', () async {
    final items=await LocalPreviousPaperCandidates.loadAll();
    final rows=items.where((x)=>x.candidateId.startsWith('GK20DEC26-SR-37-Q') && x.questionNumber>=116 && x.questionNumber<=149).toList()
      ..sort((a,b)=>a.questionNumber.compareTo(b.questionNumber));
    const expected=<int,int>{
      116:2,117:3,118:2,119:3,120:1,121:1,122:3,123:2,124:2,125:2,126:1,
      127:2,128:3,129:1,130:3,131:4,132:1,133:4,134:1,135:2,136:2,137:1,
      138:1,139:3,140:1,141:2,142:3,143:2,144:1,145:4,146:1,147:3,148:3,149:1,
    };
    expect(rows,hasLength(34));
    expect(rows.map((x)=>x.questionNumber).toSet(),expected.keys.toSet());
    for(final x in rows){
      expect(x.optionsHindi,hasLength(4));
      expect(x.optionsEnglish,hasLength(4));
      expect(x.modelKeyOptionNumber,expected[x.questionNumber]);
      expect(x.questionTextHindi,isNotEmpty);
      expect(x.answerInHindi,isNotEmpty);
      expect(x.explanationHindi,isNotEmpty);
      expect(x.pdfPage,inInclusiveRange(25,31));
      expect(x.answerKeyStatus,'RPSC_OFFICIAL_FINAL_KEY_2024-10-17');
      expect(x.reviewStatus,'NEEDS_REVIEW');
      expect(x.liveDatabaseWrite,isFalse);
      expect(x.topicLookupId,startsWith('local-review:'));
    }
    final q118=rows.singleWhere((x)=>x.questionNumber==118);
    final q119=rows.singleWhere((x)=>x.questionNumber==119);
    expect(q118.answerReviewFlag,contains('OPD_SHOP_WINDOW'));
    expect(q119.answerReviewFlag,contains('TRIAGE_PROTOCOL_CONTEXT'));
    final raw=jsonDecode(await rootBundle.loadString('assets/question_bank/gk_20_dec_2026_sr37_q116_149_candidates.json')) as Map<String,dynamic>;
    expect(raw['candidate_count'],34);
    expect(raw['source_question_count'],150);
    expect(raw['deferred_question_numbers'],isEmpty);
    expect(raw['excluded_question_numbers'],<int>[150]);
    expect(raw['review_status'],'NEEDS_REVIEW');
    expect(raw['live_database_write'],false);
  });



  test('SR-45 Q1-Q27 and Q29-Q30 load 29 official-key Hindi review candidates; Q28 is deferred', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-45-Q') && item.questionNumber <= 30 && item.questionNumber != 28).toList();
    expect(rows, hasLength(29));
    expect(rows.map((item) => item.questionNumber).toSet(), <int>{...List<int>.generate(27, (i) => i + 1), 29, 30});
    for (final item in rows) {
      expect(item.conceptId, isEmpty);
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR45');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((o) => o.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.modelKeyOptionNumber, inInclusiveRange(1, 4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/45.%20gk.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-40 Q1-Q5 load five official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-SR-40-Q') &&
        item.questionNumber <= 5).toList();
    expect(rows, hasLength(5));
    expect(rows.map((item) => item.questionNumber).toSet(), <int>{1, 2, 3, 4, 5});
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR40');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsHindi.every((o) => o.text.isNotEmpty), isTrue);
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 2);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf#page=2'));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-45 Q31-Q40 load ten Hindi explanation review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-45-Q')).toList();
    final batch = rows.where((item) => item.questionNumber >= 31 && item.questionNumber <= 40).toList();
    expect(batch, hasLength(10));
    expect(batch.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(10, (i) => i + 31)));
    for (final item in batch) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR45');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 8);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-40 Q7-Q19 load thirteen official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final batch = items.where((item) =>
      item.candidateId.startsWith('GK20DEC26-SR-40-Q') &&
      item.questionNumber >= 7 && item.questionNumber <= 19).toList();
    expect(batch, hasLength(13));
    expect(batch.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(13, (i) => i + 7)));
    for (final item in batch) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR40');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.questionTextHindi, isNotEmpty);
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf#page='));
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-40 Q20-Q30 load eleven official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-40-Q') && item.questionNumber >= 20 && item.questionNumber <= 30).toList();
    expect(rows, hasLength(11));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(11, (i) => i + 20)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR40');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-45 Q41-Q46 load six official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-45-Q') && item.questionNumber >= 41 && item.questionNumber <= 46).toList();
    expect(rows, hasLength(6));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(6, (i) => i + 41)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR45');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 9);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-40 Q31-Q35 load five official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-40-Q') && item.questionNumber >= 31 && item.questionNumber <= 35).toList();
    expect(rows, hasLength(5));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(5, (i) => i + 31)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR40');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 10);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-45 Q47-Q51 load five official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-45-Q') && item.questionNumber >= 47 && item.questionNumber <= 51).toList();
    expect(rows, hasLength(5));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(5, (i) => i + 47)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR45');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 10);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-40 Q36-Q40 load five official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-40-Q') && item.questionNumber >= 36 && item.questionNumber <= 40).toList();
    expect(rows, hasLength(5));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(5, (i) => i + 36)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR40');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 11);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-45 Q52-Q56 load five official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-45-Q') && item.questionNumber >= 52 && item.questionNumber <= 56).toList();
    expect(rows, hasLength(5));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(5, (i) => i + 52)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR45');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 11);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-40 Q41-Q45 load five official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-40-Q') && item.questionNumber >= 41 && item.questionNumber <= 45).toList();
    expect(rows, hasLength(5));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(5, (i) => i + 41)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR40');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-45 Q57-Q61 load five official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-45-Q') && item.questionNumber >= 57 && item.questionNumber <= 61).toList();
    expect(rows, hasLength(5));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(5, (i) => i + 57)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR45');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-40 Q46-Q49 load four official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-40-Q') && item.questionNumber >= 46 && item.questionNumber <= 49).toList();
    expect(rows, hasLength(4));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(4, (i) => i + 46)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR40');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-45 Q62-Q65 load four official-key Hindi review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final rows = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-45-Q') && item.questionNumber >= 62 && item.questionNumber <= 65).toList();
    expect(rows, hasLength(4));
    expect(rows.map((item) => item.questionNumber).toSet(), Set<int>.from(List<int>.generate(4, (i) => i + 62)));
    for (final item in rows) {
      expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_SR45');
      expect(item.topicLookupId, startsWith('local-review:'));
      expect(item.optionsHindi, hasLength(4));
      expect(item.optionsEnglish, hasLength(4));
      expect(item.answerInHindi, 'विकल्प ${item.modelKeyOptionNumber} — ${item.modelKeyOptionText}');
      expect(item.explanationHindi, isNotEmpty);
      expect(item.pdfPage, 13);
      expect(item.answerKeyStatus, 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13');
      expect(item.reviewStatus, 'NEEDS_REVIEW');
      expect(item.liveDatabaseWrite, isFalse);
    }
  });

  test('SR-41 to SR-44 load all 289 Hindi official-final-key local review candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    const counts = <String, int>{'SR-41': 74, 'SR-42': 72, 'SR-43': 70, 'SR-44': 73};
    const keyStatuses = <String, String>{
      'SR-41': 'RPSC_OFFICIAL_FINAL_KEY_2024-01-23',
      'SR-42': 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
      'SR-43': 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
      'SR-44': 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    };
    // Some original papers provide Hindi-only question/options. Preserve that
    // source-language state instead of inventing English translations.
    const englishOptionCounts = <String, int>{
      'SR-41': 69,
      'SR-42': 72,
      'SR-43': 47,
      'SR-44': 25,
    };
    const excluded = <String, Set<int>>{
      'SR-41': <int>{75},
      'SR-42': <int>{20, 34, 71},
      'SR-43': <int>{7, 13, 30, 42, 71},
      'SR-44': <int>{35, 58},
    };
    final rows = items.where((item) => counts.keys.any(
      (source) => item.candidateId.startsWith('GK20DEC26-$source-Q'),
    )).toList(growable: false);
    expect(rows, hasLength(289));
    expect(rows.map((item) => item.candidateId).toSet(), hasLength(289));
    for (final source in counts.keys) {
      final sourceRows = rows.where((item) =>
        item.candidateId.startsWith('GK20DEC26-$source-Q')).toList();
      final expected = <int>{
        for (var n = 1; n <= 75; n++) if (!excluded[source]!.contains(n)) n,
      };
      expect(sourceRows, hasLength(counts[source]!));
      expect(sourceRows.where((item) => item.optionsEnglish.isNotEmpty), hasLength(englishOptionCounts[source]!));
      expect(sourceRows.map((item) => item.questionNumber).toSet(), expected);
      for (final item in sourceRows) {
        expect(item.conceptId, isEmpty);
        expect(item.canonicalMappingStatus, 'SUBTOPIC_REVIEW_PENDING_${source.replaceAll('-', '')}');
        expect(item.subject, isNotEmpty);
        expect(item.topic, isNotEmpty);
        expect(item.subtopic, isNotEmpty);
        expect(item.topicLookupId, startsWith('local-review:'));
        expect(item.questionTextHindi, isNotEmpty);
        expect(item.optionsHindi, hasLength(4));
        expect(item.optionsHindi.every((o) => o.key.isNotEmpty && o.text.isNotEmpty), isTrue);
        expect(
          item.optionsEnglish.isEmpty || item.optionsEnglish.length == 4,
          isTrue,
        );
        expect(item.optionsEnglish.every((option) => option.isNotEmpty), isTrue);
        expect(item.modelKeyOptionNumber, inInclusiveRange(1, 4));
        expect(item.answerInHindi, isNotEmpty);
        expect(item.explanationHindi, isNotEmpty);
        expect(item.pdfPage, greaterThan(1));
        expect(item.sourceReference, isNotEmpty);
        expect(item.sourcePdfUrl, startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/'));
        expect(item.answerKeyStatus, keyStatuses[source]);
        expect(item.reviewStatus, 'NEEDS_REVIEW');
        expect(item.previousYearPaperLane, 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM');
        expect(item.liveDatabaseWrite, isFalse);
      }
    }
    final sr41Q1=rows.singleWhere((item)=>item.candidateId=='GK20DEC26-SR-41-Q001');
    expect(sr41Q1.subject, 'भारतीय इतिहास');
    expect(sr41Q1.topic, 'सामाजिक सुधार एवं प्रेस');
    expect(sr41Q1.subtopic, 'राजा राममोहन राय से संबंधित समाचार-पत्र');
  });

}
