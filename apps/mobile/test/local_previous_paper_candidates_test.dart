import 'package:flutter_test/flutter_test.dart';
import 'package:ai_comp_mobile/data/local_previous_paper_candidates.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(LocalPreviousPaperCandidates.resetForTests);

  test('bundled RPSC previous-paper candidates contain 380 mapped review-only MCQs', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();

    expect(items, hasLength(380));
    expect(items.map((item) => item.candidateId).toSet(), hasLength(380));
    expect(items.every((item) => item.conceptId.isNotEmpty), isTrue);
    expect(items.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(items.every((item) => item.reviewStatus == 'NEEDS_REVIEW'), isTrue);
    expect(
      items.every((item) =>
          item.previousYearPaperLane ==
              'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
          item.liveDatabaseWrite == false),
      isTrue,
    );
    expect(items.where((item) => item.examName.contains('Senior Teacher')), hasLength(100));
    expect(items.where((item) => item.examName.contains('Junior Legal Officer')), hasLength(150));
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

  test('English-section candidates preserve original English questions and all options', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final english = items.where((item) => item.originalQuestionTextEnglish != null).toList();

    expect(english, hasLength(75));
    expect(english.every((item) => item.optionsHindi.every((option) =>
        option.originalEnglishText != null)), isTrue);
    expect(english.every((item) => item.answerInHindi.isNotEmpty), isTrue);
  });

  test('topic filter does not assign unrelated old questions to cenotaphs and chhatris', () async {
    const chhatriConcept =
        'catalog.rajasthan_art_and_culture_architecture_and_heritage_cenotaphs_and_chhatris';

    final items =
        await LocalPreviousPaperCandidates.loadForConcept(chhatriConcept);

    expect(items, isEmpty);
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

    expect(items, isNotEmpty);
    expect(items.every((item) => item.conceptId == concept), isTrue);
    expect(items.every((item) => item.subtopic == 'Rathore'), isTrue);
  });
}
