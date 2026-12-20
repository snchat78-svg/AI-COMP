import 'package:flutter_test/flutter_test.dart';
import 'package:ai_comp_mobile/data/local_previous_paper_candidates.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(LocalPreviousPaperCandidates.resetForTests);

  test('bundled RPSC previous-paper candidates contain 250 mapped review-only MCQs', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();

    expect(items, hasLength(250));
    expect(items.map((item) => item.candidateId).toSet(), hasLength(250));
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
