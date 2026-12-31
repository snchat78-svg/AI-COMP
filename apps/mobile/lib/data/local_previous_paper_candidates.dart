import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class LocalPreviousPaperTopic {
  const LocalPreviousPaperTopic({
    required this.conceptId,
    required this.label,
    required this.subject,
    required this.topic,
    required this.subtopic,
  });

  final String conceptId;
  final String label;
  final String subject;
  final String topic;
  final String subtopic;

  factory LocalPreviousPaperTopic.fromJson(Map<String, dynamic> json) =>
      LocalPreviousPaperTopic(
        conceptId: _readString(json['concept_id']),
        label: _readString(json['label']),
        subject: _readString(json['subject']),
        topic: _readString(json['topic']),
        subtopic: _readString(json['subtopic']),
      );
}

class LocalPreviousPaperOption {
  const LocalPreviousPaperOption({
    required this.key,
    required this.text,
    this.originalEnglishText,
  });

  final String key;
  final String text;
  final String? originalEnglishText;

  factory LocalPreviousPaperOption.fromJson(Map<String, dynamic> json, {String? originalEnglishText}) {
    return LocalPreviousPaperOption(
      key: _readString(json['key']),
      text: _readString(json['text']),
      originalEnglishText: originalEnglishText,
    );
  }
}

class LocalPreviousPaperCandidate {
  const LocalPreviousPaperCandidate({
    required this.candidateId,
    required this.conceptId,
    this.relatedConceptIds = const [],
    this.relatedTopics = const [],
    required this.subject,
    required this.topic,
    required this.subtopic,
    required this.questionNumber,
    required this.questionTextHindi,
    required this.optionsHindi,
    required this.modelKeyOptionNumber,
    required this.answerInHindi,
    required this.examName,
    required this.examYear,
    required this.examDate,
    required this.paperName,
    required this.pdfPage,
    required this.sourceLabel,
    required this.sourceReference,
    required this.sourcePdfUrl,
    required this.answerKeyLabel,
    required this.answerKeyStatus,
    required this.reviewStatus,
    required this.previousYearPaperLane,
    required this.liveDatabaseWrite,
    this.originalQuestionTextEnglish,
    this.questionImageAsset,
    this.optionsEnglish = const [],
    this.explanationHindi,
    this.answerReviewFlag = '',
    this.answerReviewStatus = '',
    this.canonicalMappingStatus = '',
  });

  final String candidateId;
  final String conceptId;
  final List<String> relatedConceptIds;
  final List<LocalPreviousPaperTopic> relatedTopics;
  final String subject;
  final String topic;
  final String subtopic;
  final int questionNumber;
  final String questionTextHindi;
  final List<LocalPreviousPaperOption> optionsHindi;
  final int modelKeyOptionNumber;
  final String answerInHindi;
  final String examName;
  final int examYear;
  final String examDate;
  final String paperName;
  final int pdfPage;
  final String sourceLabel;
  final String sourceReference;
  final String sourcePdfUrl;
  final String answerKeyLabel;
  final String answerKeyStatus;
  final String reviewStatus;
  final String previousYearPaperLane;
  final bool liveDatabaseWrite;
  final String? originalQuestionTextEnglish;
  final String? questionImageAsset;
  final List<String> optionsEnglish;
  final String? explanationHindi;
  final String answerReviewFlag;
  final String answerReviewStatus;
  final String canonicalMappingStatus;

  /// Canonical IDs take precedence. When a source candidate has no canonical
  /// ID but explicitly declares pending subtopic mapping, use a stable local
  /// grouping key only for the offline review-only Previous Paper lane.
  String get topicLookupId {
    if (conceptId.isNotEmpty) return conceptId;
    if (!canonicalMappingStatus.contains('SUBTOPIC_REVIEW_PENDING') ||
        subject.isEmpty ||
        topic.isEmpty ||
        subtopic.isEmpty) {
      return '';
    }
    return 'local-review:${Uri.encodeComponent(subject)}:'
        '${Uri.encodeComponent(topic)}:${Uri.encodeComponent(subtopic)}';
  }

  String get modelKeyOptionText {
    final index = modelKeyOptionNumber - 1;
    if (index < 0 || index >= optionsHindi.length) return '';
    return optionsHindi[index].text;
  }

  factory LocalPreviousPaperCandidate.fromJson(Map<String, dynamic> json) {
    final rawOptions = json['options_hi'];
    if (rawOptions is! List) {
      throw const FormatException('Previous-paper candidate options_hi must be a list.');
    }
    final englishRaw = json['options_en'];
    final englishOptions = englishRaw is List
        ? englishRaw
            .whereType<Map>()
            .map((value) => _readString(Map<String, dynamic>.from(value)['text']))
            .toList(growable: false)
        : const <String>[];
    final hindiOptions = rawOptions.whereType<Map>().map((value) {
      final option = Map<String, dynamic>.from(value);
      final key = _readString(option['key']);
      final index = int.tryParse(key);
      return LocalPreviousPaperOption.fromJson(
        option,
        originalEnglishText: index != null && index > 0 && index <= englishOptions.length
            ? englishOptions[index - 1]
            : null,
      );
    }).toList(growable: false);

    return LocalPreviousPaperCandidate(
      candidateId: _readString(json['candidate_id']),
      conceptId: _readString(json['concept_id']),
      relatedConceptIds: _readStringList(json['related_concept_ids']),
      relatedTopics: _readMapList(json['related_topics']).map(LocalPreviousPaperTopic.fromJson).toList(growable: false),
      subject: _readString(json['canonical_subject']),
      topic: _readString(json['canonical_topic']),
      subtopic: _readString(json['canonical_subtopic']),
      questionNumber: _readInt(json['question_number']),
      questionTextHindi: _readString(json['question_text_hi']),
      optionsHindi: hindiOptions,
      modelKeyOptionNumber: _readInt(json['model_key_option_number']),
      answerInHindi: _readString(json['answer_in_hindi']),
      examName: _readString(json['exam_name']),
      examYear: _readInt(json['exam_year']),
      examDate: _readString(json['exam_date']),
      paperName: _readString(json['paper_name']),
      pdfPage: _readInt(json['pdf_page']),
      sourceLabel: _readString(json['source_label']),
      sourceReference: _readString(json['source_reference']),
      sourcePdfUrl: _readString(json['source_pdf_url']),
      answerKeyLabel: _readString(json['answer_key_label']),
      answerKeyStatus: _readString(json['answer_key_status']),
      reviewStatus: _readString(json['review_status']),
      previousYearPaperLane: _readString(json['previous_year_paper_lane']),
      liveDatabaseWrite: json['live_database_write'] == true,
      originalQuestionTextEnglish: _optionalString(json['original_question_text_en']),
      questionImageAsset: _optionalString(json['question_image_asset']),
      optionsEnglish: englishOptions,
      explanationHindi: _optionalString(json['explanation_hi']),
      answerReviewFlag: _readString(json['answer_review_flag']),
      answerReviewStatus: _readString(json['answer_review_status']),
      canonicalMappingStatus: _readString(json['canonical_mapping_status']),
    );
  }
}

class LocalPreviousPaperCandidates {
  LocalPreviousPaperCandidates._();

  static const String _assetPath =
      'assets/question_bank/rpsc_previous_year_question_candidates.json';
  static const String _sr8AssetPath =
      'assets/question_bank/gk_20_dec_2026_sr8_q1_40_candidates.json';
  static const String _sr11GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr11_q1_40_candidates.json';
  static const String _sr12GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr12_q1_40_candidates.json';
  static const String _sr15GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr15_q1_40_candidates.json';
  static const String _sr16GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr16_q1_40_candidates.json';
  static const String _sr17GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr17_q1_100_candidates.json';
  static const String _sr18GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr18_q1_100_candidates.json';
  static const String _sr19GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr19_q1_100_candidates.json';
  static const String _sr20GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr20_q1_150_candidates.json';
  static const String _sr21GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr21_q1_20_candidates.json';
  static const String _sr21Q21To30GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr21_q21_30_candidates.json';
  static const String _sr21Q31To40GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr21_q31_40_candidates.json';
  static const String _sr21Q41To50GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr21_q41_50_candidates.json';
  static const String _sr21Q44To60GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr21_q44_60_candidates.json';
  static const String _sr22GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr22_q1_100_candidates.json';
  static const String _sr23GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr23_q1_150_candidates.json';
  static const String _sr24GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr24_q1_150_candidates.json';
  static const String _sr25GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr25_q1_150_candidates.json';
  static const String _sr26GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q1_10_candidates.json';
  static const String _sr26GkNextAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q11_20_candidates.json';
  static const String _sr26GkThirdAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q21_30_candidates.json';
  static const String _sr26GkFourthAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q31_40_candidates.json';
  static const String _sr26GkFifthAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q41_50_candidates.json';
  static const String _sr26GkSixthAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q51_60_candidates.json';
  static const String _sr26GkSeventhAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q61_70_candidates.json';
  static const String _sr26GkEighthAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q71_80_candidates.json';
  static const String _sr26GkNinthAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q81_90_candidates.json';
  static const String _sr26GkTenthAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr26_q91_100_candidates.json';
  static const String _sr32RajasthanGkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr32_rj_gk_q1_40_candidates.json';
  static const String _sr33RajasthanGkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr33_rj_gk_q1_40_candidates.json';
  static const String _sr1GkAssetPath =
      'assets/question_bank/sr1_gk_q1_100_candidates.json';
  static const String _sr2RawReviewAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr2_raw_ocr_q1_150_candidates.json';
  static const String _sr3AyushReviewAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr3_ayush_q41_150_candidates.json';
  static const String _sr4AyushReviewAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr4_ayush_q41_150_candidates.json';
  static const String _sr3GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr3_q1_40_candidates.json';
  static const String _sr4GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr4_q1_40_candidates.json';
  static const String _sr13GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr13_q1_100_candidates.json';
  static const String _sr14GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr14_q1_100_candidates.json';
  static const String _sr9RajasthanGkAssetPath =
      'assets/question_bank/sr9_rajasthan_gk_q1_40_candidates.json';
  static const String _sr9ChemistryAssetPath =
      'assets/question_bank/sr9_chemistry_q41_50_candidates.json';
  static const String _sr9ChemistryNextAssetPath =
      'assets/question_bank/sr9_chemistry_q51_60_candidates.json';
  static const String _sr6GkAssetPath =
      'assets/question_bank/sr6_gk_q1_10_candidates.json';
  static const String _sr6GkNextAssetPath =
      'assets/question_bank/sr6_gk_q11_24_candidates.json';
  static const String _sr6GkThirdAssetPath =
      'assets/question_bank/sr6_gk_q25_37_candidates.json';
  static const String _sr6GkFourthAssetPath =
      'assets/question_bank/sr6_gk_q38_40_candidates.json';
  static const String _sr6GkHeldAssetPath =
      'assets/question_bank/sr6_gk_q20_33_candidates.json';
  static const String _sr7GkAssetPath =
      'assets/question_bank/sr7_gk_q1_10_candidates.json';
  static const String _sr7GkNextAssetPath =
      'assets/question_bank/sr7_gk_q11_20_candidates.json';
  static const String _sr7GkThirdAssetPath =
      'assets/question_bank/sr7_gk_q21_30_candidates.json';
  static const String _sr7GkFourthAssetPath =
      'assets/question_bank/sr7_gk_q31_40_candidates.json';
  static const String _sr7GkFifthAssetPath =
      'assets/question_bank/sr7_gk_q41_50_candidates.json';
  static const String _sr7GkSixthAssetPath =
      'assets/question_bank/sr7_gk_q51_60_candidates.json';
  static const String _sr7GkSeventhAssetPath =
      'assets/question_bank/sr7_gk_q61_80_candidates.json';
  static const String _sr7GkEighthAssetPath =
      'assets/question_bank/sr7_gk_q81_100_candidates.json';
  static const String _sr10GkAssetPath =
      'assets/question_bank/sr10_gk_q1_20_candidates.json';
  static const String _sr10GkNextAssetPath =
      'assets/question_bank/sr10_gk_q21_40_candidates.json';
  static const String _sr10GkThirdAssetPath =
      'assets/question_bank/sr10_gk_q41_60_candidates.json';
  static const String _sr10GkFourthAssetPath =
      'assets/question_bank/sr10_gk_q61_80_candidates.json';
  static const String _sr10GkFifthAssetPath =
      'assets/question_bank/sr10_gk_q81_100_candidates.json';
  static const String _sr8SubjectAssetPath =
      'assets/question_bank/sr8_subject_q41_50_candidates.json';
  static const String _sr8SubjectNextAssetPath =
      'assets/question_bank/sr8_subject_q51_60_candidates.json';
  static const String _sr8SubjectThirdAssetPath =
      'assets/question_bank/sr8_subject_q61_70_candidates.json';
  static const String _sr8SubjectFourthAssetPath =
      'assets/question_bank/sr8_subject_q71_80_candidates.json';
  static const String _sr8SubjectFifthAssetPath =
      'assets/question_bank/sr8_subject_q81_90_candidates.json';
  static const String _sr8SubjectSixthAssetPath =
      'assets/question_bank/sr8_subject_q91_100_candidates.json';
  static const String _sr8SubjectSeventhAssetPath =
      'assets/question_bank/sr8_subject_q101_110_candidates.json';
  static const String _sr8SubjectEighthAssetPath =
      'assets/question_bank/sr8_subject_q111_120_candidates.json';
  static const String _sr8SubjectNinthAssetPath =
      'assets/question_bank/sr8_subject_q121_130_candidates.json';

  static Future<List<LocalPreviousPaperCandidate>>? _cachedAll;

  @visibleForTesting
  static void primeForTests(List<LocalPreviousPaperCandidate> items) {
    _cachedAll = Future.value(List.unmodifiable(items));
  }

  @visibleForTesting
  static void resetForTests() {
    _cachedAll = null;
  }

  static Future<List<LocalPreviousPaperCandidate>> loadAll() {
    return _cachedAll ??= _readAsset();
  }

  static Future<List<LocalPreviousPaperCandidate>> loadForConcept(
    String conceptId,
  ) async {
    final items = await loadAll();
    return items
        .where((item) => item.topicLookupId == conceptId || item.relatedConceptIds.contains(conceptId))
        .toList(growable: false);
  }

  static Future<List<LocalPreviousPaperCandidate>> _readAsset() async {
    final decoded = jsonDecode(await rootBundle.loadString(_assetPath));
    if (decoded is! Map<String, dynamic> || decoded['items'] is! List) {
      throw const FormatException('Previous-paper candidate asset has an invalid structure.');
    }
    if (decoded['candidate_count'] != 250 ||
        decoded['review_status'] != 'NEEDS_REVIEW' ||
        decoded['live_database_write'] != false ||
        decoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('Previous-paper candidate asset review guard is invalid.');
    }

    final rows = (decoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    final ids = rows.map((item) => item.candidateId).toSet();
    if (rows.length != 250 ||
        ids.length != rows.length ||
        rows.any((item) =>
            item.candidateId.isEmpty ||
            item.topicLookupId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.examName.isEmpty ||
            item.paperName.isEmpty ||
            item.sourceReference.isEmpty ||
            item.sourcePdfUrl.startsWith('https://') != true ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'Previous-paper candidates must be unique, complete, four-option, source-located and review-only.',
      );
    }

    final sr8Decoded = jsonDecode(await rootBundle.loadString(_sr8AssetPath));
    if (sr8Decoded is! Map<String, dynamic> ||
        sr8Decoded['items'] is! List ||
        sr8Decoded['candidate_count'] != 40 ||
        sr8Decoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8Decoded['live_database_write'] != false ||
        sr8Decoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 GK candidate asset review guard is invalid.');
    }

    final sr8Rows = (sr8Decoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8Rows.length != 40 ||
        sr8Rows.map((item) => item.candidateId).toSet().length != 40 ||
        sr8Rows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 candidates must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr11GkRows = await _readSeriesGkAsset(
      _sr11GkAssetPath,
      sourceId: 'SR-11',
      examName: 'RPSC Lecturer (Ayush Department) CBRT Examination 2025 — Samhita Maulik Siddhant',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/11.',
    );
    final sr12GkRows = await _readSeriesGkAsset(
      _sr12GkAssetPath,
      sourceId: 'SR-12',
      examName: 'RPSC Lecturer (Ayush Department) CBRT Examination 2025 — Panchkarma',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/12.',
    );
    final sr15GkRows = await _readSeriesGkAsset(
      _sr15GkAssetPath,
      sourceId: 'SR-15',
      examName: 'RPSC Lecturer (Ayush Department) CBRT Examination 2025 — Kaumarbhritya',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/15.',
    );

    final sr13GkRows = await _readSeriesGkAsset(
      _sr13GkAssetPath,
      sourceId: 'SR-13',
      examName: 'RPSC Assistant Engineer DOP (A-4/2) Combined Competitive Examination 2024 — General Knowledge and General Science',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/13.',
      expectedCount: 98,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03',
      excludedQuestionNumbers: const <int>{31, 88},
    );
    final sr14GkRows = await _readSeriesGkAsset(
      _sr14GkAssetPath,
      sourceId: 'SR-14',
      examName: 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — General Knowledge Group-C',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/14.',
      expectedCount: 100,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_MODEL_ANSWER_KEY_2026-07-30',
    );


    final sr16GkRows = await _readSeriesGkAsset(
      _sr16GkAssetPath,
      sourceId: 'SR-16',
      examName: 'RPSC Agriculture Department Exam 2024 — General Knowledge (Paper-I)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/16.',
      expectedCount: 40,
      expectedMaxQuestionNumber: 40,
      answerKeyStatus: 'RPSC_MODEL_ANSWER_KEY_2025-12-09',
    );
    final sr17GkRows = await _readSeriesGkAsset(
      _sr17GkAssetPath,
      sourceId: 'SR-17',
      examName: 'RPSC Senior Teacher (Secondary Education Department) Competitive Examination 2025 — General Knowledge Group-B',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/17.',
      expectedCount: 100,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_MODEL_ANSWER_KEY_2026-07-28_GROUP_B_REPRODUCED_COPY',
    );
    final sr18GkRows = await _readSeriesGkAsset(
      _sr18GkAssetPath,
      sourceId: 'SR-18',
      examName: 'RPSC Sub-Inspector / Platoon Commander Combined Competitive Examination 2025 — GK & GS Paper-II',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/18.',
      expectedCount: 100,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_MODEL_ANSWER_KEY_2026-04-07_REPRODUCED_COPY',
    );

    final sr19Rows = await _readSeriesGkAsset(
      _sr19GkAssetPath,
      sourceId: 'SR-19',
      examName: 'RPSC School Lecturer & Coach (Secondary Education Department) Competitive Exam 2024 — Paper-I General Knowledge',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/19. Gk .pdf',
      expectedCount: 100,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_FINAL_KEY_2026-02-27_REPRODUCED_BY_TOPKARO',
      excludedQuestionNumbers: const <int>{},
    );
    final sr20Rows = await _readSeriesGkAsset(
      _sr20GkAssetPath,
      sourceId: 'SR-20',
      examName: 'RPSC Public Relations Officer (Information & Public Relations Department) Competitive Exam 2024 — GK & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/20. gk.pdf',
      expectedCount: 148,
      expectedMaxQuestionNumber: 150,
      answerKeyStatus: 'PYQ_SAARTHI_ANSWER_SOURCE_RPSC_MODEL_KEY_2025-05-26_RECONCILIATION_PENDING',
      excludedQuestionNumbers: const <int>{68,149},
    );
    final sr21Rows = await _readSeriesGkAsset(
      _sr21GkAssetPath,
      sourceId: 'SR-21',
      examName: 'RPSC PTI and Librarian (Sanskrit College Education Department) Competitive Exam 2024 — Paper-III General Studies of Rajasthan',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/21. gk.pdf',
      expectedCount: 20,
      expectedMaxQuestionNumber: 20,
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING',
    );

    final sr21Q21To30Rows = await _readSeriesGkAsset(
      _sr21Q21To30GkAssetPath,
      sourceId: 'SR-21',
      examName: 'RPSC PTI and Librarian (Sanskrit College Education Department) Competitive Exam 2024 — Paper-III General Studies of Rajasthan',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/21. gk.pdf',
      expectedCount: 6,
      expectedMaxQuestionNumber: 30,
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING',
      expectedQuestionNumbers: const <int>{22, 23, 25, 27, 29, 30},
    );

    final sr21Q31To40Rows = await _readSeriesGkAsset(
      _sr21Q31To40GkAssetPath,
      sourceId: 'SR-21',
      examName: 'RPSC PTI and Librarian (Sanskrit College Education Department) Competitive Exam 2024 — Paper-III General Studies of Rajasthan',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/21. gk.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 40,
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING',
      expectedQuestionNumbers: const <int>{31, 32, 33, 34, 35, 37, 38, 39, 40},
    );

    final sr21Q41To50Rows = await _readSeriesGkAsset(
      _sr21Q41To50GkAssetPath,
      sourceId: 'SR-21',
      examName: 'RPSC PTI and Librarian (Sanskrit College Education Department) Competitive Exam 2024 — Paper-III General Studies of Rajasthan',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/21. gk.pdf',
      expectedCount: 4,
      expectedMaxQuestionNumber: 50,
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING',
      expectedQuestionNumbers: const <int>{41, 42, 43, 50},
    );

    final sr21Q44To60Rows = await _readSeriesGkAsset(
      _sr21Q44To60GkAssetPath,
      sourceId: 'SR-21',
      examName: 'RPSC PTI and Librarian (Sanskrit College Education Department) Competitive Exam 2024 — Paper-III General Studies of Rajasthan',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/21. gk.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 60,
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2025-05-15_FINAL_KEY_RECONCILIATION_PENDING',
      expectedQuestionNumbers: const <int>{44, 45, 48, 51, 52, 53, 54, 55, 60},
    );

    final sr22Rows = await _readSeriesGkAsset(
      _sr22GkAssetPath,
      sourceId: 'SR-22',
      examName: 'RPSC Librarian Grade-II (School Education Department) Competitive Exam 2024 — Paper-I General Knowledge',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/22. gk.pdf',
      expectedCount: 98,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'PYQ_SAARTHI_ANSWER_SOURCE_RPSC_FINAL_KEY_2025-08-11_RECONCILIATION_PENDING',
      excludedQuestionNumbers: const <int>{6,28},
    );
    final sr23Rows = await _readSeriesGkAsset(
      _sr23GkAssetPath,
      sourceId: 'SR-23',
      examName: 'RPSC Rajasthan State & Subordinate Services Combined Competitive Exam 2024 — Preliminary GK & GS',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/23. gk.pdf',
      expectedCount: 149,
      expectedMaxQuestionNumber: 150,
      answerKeyStatus: 'UNLOCKIAS_REPRODUCED_RPSC_FINAL_KEY_DELETED_Q116',
      excludedQuestionNumbers: const <int>{116},
    );
    final sr24Rows = await _readSeriesGkAsset(
      _sr24GkAssetPath,
      sourceId: 'SR-24',
      examName: 'RPSC Assistant Professor (College Education Department) Exam 2024 — Paper-II History-II',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/24. gk.pdf',
      expectedCount: 150,
      expectedMaxQuestionNumber: 150,
      answerKeyStatus: 'YOURMOCKTEST_SECONDARY_ANSWER_EXPLANATION_RPSC_FINAL_KEY_NOT_RECONCILED',
      excludedQuestionNumbers: const <int>{},
    );
    final sr25Rows = await _readSeriesGkAsset(
      _sr25GkAssetPath,
      sourceId: 'SR-25',
      examName: 'RPSC Assistant Professor (College Education Department) Exam 2024 — Paper-I History-I',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/25. gk.pdf',
      expectedCount: 150,
      expectedMaxQuestionNumber: 150,
      answerKeyStatus: 'YOURMOCKTEST_SECONDARY_ANSWER_EXPLANATION_RPSC_FINAL_KEY_NOT_RECONCILED',
      excludedQuestionNumbers: const <int>{},
    );
    final sr26GkRows = await _readSeriesGkAsset(
      _sr26GkAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 10,
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );
    final sr26GkNextRows = await _readSeriesGkAsset(
      _sr26GkNextAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 20,
      expectedQuestionNumbers: const <int>{11, 12, 13, 14, 15, 16, 17, 18, 19, 20},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );
    final sr26GkThirdRows = await _readSeriesGkAsset(
      _sr26GkThirdAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 30,
      expectedQuestionNumbers: const <int>{21, 22, 23, 24, 25, 26, 27, 28, 29, 30},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );
    final sr26GkFourthRows = await _readSeriesGkAsset(
      _sr26GkFourthAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 40,
      expectedQuestionNumbers: const <int>{31, 32, 33, 34, 35, 36, 37, 38, 39, 40},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );
    final sr26GkFifthRows = await _readSeriesGkAsset(
      _sr26GkFifthAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 50,
      expectedQuestionNumbers: const <int>{41, 42, 43, 44, 45, 46, 47, 48, 49, 50},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );
    final sr26GkSixthRows = await _readSeriesGkAsset(
      _sr26GkSixthAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 60,
      expectedQuestionNumbers: const <int>{51, 52, 53, 54, 55, 56, 57, 58, 59, 60},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );

    final sr26GkSeventhRows = await _readSeriesGkAsset(
      _sr26GkSeventhAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 70,
      expectedQuestionNumbers: const <int>{61, 62, 63, 64, 65, 66, 67, 68, 69, 70},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );

    final sr26GkEighthRows = await _readSeriesGkAsset(
      _sr26GkEighthAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 80,
      expectedQuestionNumbers: const <int>{71, 72, 73, 74, 75, 76, 77, 78, 79, 80},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );

    final sr26GkNinthRows = await _readSeriesGkAsset(
      _sr26GkNinthAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 90,
      expectedQuestionNumbers: const <int>{81, 82, 83, 84, 85, 86, 87, 88, 89, 90},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );

    final sr26GkTenthRows = await _readSeriesGkAsset(
      _sr26GkTenthAssetPath,
      sourceId: 'SR-26',
      examName: 'RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/26.',
      expectedCount: 10,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{91, 92, 93, 94, 95, 96, 97, 98, 99, 100},
      answerKeyStatus: 'RPSC_OFFICIAL_MODEL_ANSWER_KEY_2024-10-22',
    );

    final sr27GkFirstRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_q1_10_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 10,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 10},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27GkSecondRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_q11_20_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 20,
      expectedQuestionNumbers: const <int>{11, 12, 13, 14, 15, 16, 17, 18, 19, 20},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27GkThirdRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_q21_30_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 30,
      expectedQuestionNumbers: const <int>{21, 22, 23, 24, 25, 26, 27, 28, 29, 30},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27GkFourthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_q31_40_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 40,
      expectedQuestionNumbers: const <int>{31, 32, 33, 34, 35, 36, 37, 38, 39, 40},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27GkFifthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_q41_50_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 50,
      excludedQuestionNumbers: const <int>{47},
      expectedQuestionNumbers: const <int>{41, 42, 43, 44, 45, 46, 48, 49, 50},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27GkSixthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_q51_60_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 60,
      excludedQuestionNumbers: const <int>{54},
      expectedQuestionNumbers: const <int>{51, 52, 53, 55, 56, 57, 58, 59, 60},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27StatisticsSeventhRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q61_70_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 70,
      expectedQuestionNumbers: const <int>{61, 62, 63, 64, 65, 66, 67, 68, 69, 70},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27StatisticsEighthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q71_80_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 80,
      expectedQuestionNumbers: const <int>{71, 72, 73, 74, 75, 76, 77, 78, 79, 80},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27StatisticsNinthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q81_90_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 90,
      expectedQuestionNumbers: const <int>{81, 82, 83, 84, 85, 86, 87, 88, 89, 90},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27StatisticsTenthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q91_100_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{91, 92, 93, 94, 95, 96, 97, 98, 99, 100},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27MathsEleventhRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_statistics_q101_110_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 110,
      expectedQuestionNumbers: const <int>{102, 103, 104, 105, 106, 107, 108, 109, 110},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27MathsTwelfthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_mathematics_q111_120_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 120,
      excludedQuestionNumbers: const <int>{113},
      expectedQuestionNumbers: const <int>{111, 112, 114, 115, 116, 117, 118, 119, 120},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27MathsThirteenthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_mathematics_q121_130_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 130,
      expectedQuestionNumbers: const <int>{121, 122, 123, 124, 125, 126, 127, 128, 129, 130},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27MathsFourteenthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_mathematics_q131_140_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 140,
      expectedQuestionNumbers: const <int>{131, 132, 133, 134, 135, 136, 137, 138, 139, 140},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr27MathsFifteenthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr27_mathematics_q141_150_candidates.json',
      sourceId: 'SR-27',
      examName: 'RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024 — G.K. & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/27%20gk%20.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: const <int>{141, 142, 143, 144, 145, 146, 147, 148, 149, 150},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-04-01',
    );

    final sr28GkFirstRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_q1_10_candidates.json',
      sourceId: 'SR-28',
      examName: 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 10,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 10},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28GkSecondRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_q11_19_candidates.json',
      sourceId: 'SR-28',
      examName: 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 19,
      expectedQuestionNumbers: const <int>{11, 12, 13, 14, 15, 16, 17, 18, 19},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28StatisticsThirdRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q20_30_candidates.json',
      sourceId: 'SR-28',
      examName: 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 30,
      expectedQuestionNumbers: const <int>{20, 21, 22, 23, 24, 25, 26, 28, 29, 30},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28StatisticsFourthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q31_40_candidates.json',
      sourceId: 'SR-28',
      examName: 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount: 8,
      expectedMaxQuestionNumber: 40,
      excludedQuestionNumbers: const <int>{40},
      expectedQuestionNumbers: const <int>{31, 32, 34, 35, 36, 37, 38, 39},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28StatisticsFifthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q41_50_candidates.json',
      sourceId: 'SR-28',
      examName: 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 50,
      excludedQuestionNumbers: const <int>{43},
      expectedQuestionNumbers: const <int>{41, 42, 44, 45, 46, 47, 48, 49, 50},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28GkTenthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_gk_q125_150_candidates.json',
      sourceId:'SR-28', examName:'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others', sourcePathPrefix:'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount:20, expectedMaxQuestionNumber:150,
      expectedQuestionNumbers:const <int>{125,126,127,128,130,132,134,135,136,137,138,141,142,143,144,145,146,148,149,150},
      excludedQuestionNumbers:const <int>{129}, answerKeyStatus:'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28GkNinthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_gk_q101_124_candidates.json',
      sourceId:'SR-28', examName:'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others', sourcePathPrefix:'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount:7, expectedMaxQuestionNumber:124,
      expectedQuestionNumbers:const <int>{116,119,120,121,122,123,124},
      excludedQuestionNumbers:const <int>{117,118}, answerKeyStatus:'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28GkEighthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_gk_q81_100_candidates.json',
      sourceId: 'SR-28', examName: 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others', sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount: 13, expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{81, 82, 83, 84, 85, 86, 88, 89, 90, 91, 92, 94, 98},
      excludedQuestionNumbers: const <int>{95},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28StatisticsSeventhRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q61_80_candidates.json',
      sourceId: 'SR-28',
      examName: 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount: 11,
      expectedMaxQuestionNumber: 80,
      expectedQuestionNumbers: const <int>{64, 66, 67, 70, 72, 73, 74, 75, 77, 78, 79},
      excludedQuestionNumbers: const <int>{69},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr28StatisticsSixthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr28_statistics_q51_60_candidates.json',
      sourceId: 'SR-28',
      examName: 'RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/28.%20gk.pdf',
      expectedCount: 6,
      expectedMaxQuestionNumber: 60,
      expectedQuestionNumbers: const <int>{51, 52, 54, 55, 57, 59},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-09-02',
    );

    final sr29GkFirstRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_q1_10_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 10,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 10},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkSecondRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_q11_19_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 19,
      expectedQuestionNumbers: const <int>{11, 12, 13, 14, 15, 16, 17, 18, 19},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkThirdRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_q20_28_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 28,
      expectedQuestionNumbers: const <int>{20, 21, 22, 23, 24, 25, 26, 27, 28},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkFourthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_q29_33_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 5,
      expectedMaxQuestionNumber: 33,
      expectedQuestionNumbers: const <int>{29, 30, 31, 32, 33},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkFifthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_q34_42_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 42,
      expectedQuestionNumbers: const <int>{34, 35, 36, 37, 38, 39, 40, 41, 42},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkSixthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_rj_gk_q44_52_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 6,
      expectedMaxQuestionNumber: 52,
      expectedQuestionNumbers: const <int>{44, 46, 48, 49, 50, 52},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkSeventhRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_rj_gk_q59_70_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 7,
      expectedMaxQuestionNumber: 70,
      expectedQuestionNumbers: const <int>{59, 64, 65, 67, 68, 69, 70},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkEighthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_rj_gk_q81_90_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 90,
      expectedQuestionNumbers: const <int>{81, 82, 83, 84, 85, 86, 87, 88, 89, 90},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkNinthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_rj_gk_q91_100_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{91, 92, 93, 94, 95, 96, 97, 98, 99, 100},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkTenthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_rj_gk_q101_110_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 110,
      expectedQuestionNumbers: const <int>{101, 102, 103, 104, 105, 106, 107, 108, 109, 110},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkEleventhRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_rj_gk_q114_116_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 3,
      expectedMaxQuestionNumber: 116,
      expectedQuestionNumbers: const <int>{114, 115, 116},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr29GkTwelfthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_rj_gk_q119_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 1,
      expectedMaxQuestionNumber: 119,
      expectedQuestionNumbers: const <int>{119},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr30RajasthanGkFirstRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q1_9_candidates.json',
      sourceId: 'SR-30',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf',
      expectedCount: 9,
      expectedMaxQuestionNumber: 9,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 9},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr30RajasthanGkSecondRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q13_15_candidates.json',
      sourceId: 'SR-30',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf',
      expectedCount: 3,
      expectedMaxQuestionNumber: 15,
      expectedQuestionNumbers: const <int>{13, 14, 15},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr30RajasthanGkThirdRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q17_23_candidates.json',
      sourceId: 'SR-30',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf',
      expectedCount: 7,
      expectedMaxQuestionNumber: 23,
      expectedQuestionNumbers: const <int>{17, 18, 19, 20, 21, 22, 23},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr30RajasthanGkFourthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q25_28_candidates.json',
      sourceId: 'SR-30',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf',
      expectedCount: 4,
      expectedMaxQuestionNumber: 28,
      expectedQuestionNumbers: const <int>{25, 26, 27, 28},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr30RajasthanGkFifthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q33_candidates.json',
      sourceId: 'SR-30',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf',
      expectedCount: 1,
      expectedMaxQuestionNumber: 33,
      expectedQuestionNumbers: const <int>{33},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr31FoodSafetyQ131To150Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q131_150_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 20,
      expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: const <int>{131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr31FoodSafetyQ107To129Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q107_129_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 23,
      expectedMaxQuestionNumber: 129,
      expectedQuestionNumbers: const <int>{107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr31FoodSafetyQ101To105Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q101_105_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 5,
      expectedMaxQuestionNumber: 105,
      expectedQuestionNumbers: const <int>{101, 102, 103, 104, 105},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr31FoodSafetyQ80To100Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q80_100_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 21,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr31FoodSafetyQ73To79Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q73_79_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 7,
      expectedMaxQuestionNumber: 79,
      expectedQuestionNumbers: const <int>{73, 74, 75, 76, 77, 78, 79},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr31FoodSafetyQ51To71Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q51_71_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 21,
      expectedMaxQuestionNumber: 71,
      expectedQuestionNumbers: const <int>{51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr31FoodSafetyQ44To49Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q44_49_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 6,
      expectedMaxQuestionNumber: 49,
      expectedQuestionNumbers: const <int>{44, 45, 46, 47, 48, 49},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr31FoodSafetyRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_food_safety_q29_42_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 14,
      expectedMaxQuestionNumber: 42,
      expectedQuestionNumbers: const <int>{29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr31RajasthanGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_rj_gk_q1_21_q28_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022 — G.K. and Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 21,
      expectedMaxQuestionNumber: 28,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 21, 28},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr32RajasthanGkRows = await _readSeriesGkAsset(
      _sr32RajasthanGkAssetPath,
      sourceId: 'SR-32',
      examName: 'Assistant Town Planner (Town Planning Department) Comp. Exam - 2022 — GK & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/32.gk.pdf',
      expectedCount: 29,
      expectedMaxQuestionNumber: 40,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 26, 28, 29, 33, 34, 36, 37, 38, 39, 40},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-06-24',
    );

    final sr33RajasthanGkRows = await _readSeriesGkAsset(
      _sr33RajasthanGkAssetPath,
      sourceId: 'SR-33',
      examName: 'Assistant Engineer - Civil (Local Self Govt. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/33.%20gk.pdf',
      expectedCount: 17,
      expectedMaxQuestionNumber: 40,
      expectedQuestionNumbers: const <int>{2, 13, 15, 18, 19, 20, 21, 23, 24, 26, 32, 33, 34, 35, 36, 39, 40},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-06-20',
    );

    final sr34RajasthanGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr34_rj_gk_q1_100_candidates.json',
      sourceId: 'SR-34',
      examName: 'Senior Physical Education Teacher (Sec. Edu. Dept.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/34.%20gk.pdf',
      expectedCount: 42,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 12, 13, 15, 17, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 79, 80, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 97, 98, 99, 100},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-01-24',
    );

    final sr35RajasthanGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr35_rj_gk_q1_100_candidates.json',
      sourceId: 'SR-35',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/35.%20gk.pdf',
      expectedCount: 45,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 95, 96, 97, 98, 99},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr30OtherSectionRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr30_other_section_q58_79_candidates.json',
      sourceId: 'SR-30',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf',
      expectedCount: 22,
      expectedMaxQuestionNumber: 79,
      expectedQuestionNumbers: const <int>{58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr30IndianWorldGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr30_indian_world_gk_q10_57_candidates.json',
      sourceId: 'SR-30',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf',
      expectedCount: 29,
      expectedMaxQuestionNumber: 57,
      expectedQuestionNumbers: const <int>{10, 16, 29, 30, 31, 32, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 50, 51, 52, 53, 54, 55, 56, 57},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr29IndianWorldGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr29_indian_world_gk_q43_120_candidates.json',
      sourceId: 'SR-29',
      examName: 'RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/29.%20gk.pdf',
      expectedCount: 30,
      expectedMaxQuestionNumber: 120,
      expectedQuestionNumbers: const <int>{43, 45, 47, 51, 53, 55, 56, 57, 58, 60, 61, 62, 63, 66, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 111, 112, 113, 117, 118, 120},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-07-22',
    );

    final sr31IndianWorldGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr31_indian_world_gk_q22_27_candidates.json',
      sourceId: 'SR-31',
      examName: 'Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf',
      expectedCount: 6,
      expectedMaxQuestionNumber: 27,
      expectedQuestionNumbers: const <int>{22, 23, 24, 25, 26, 27},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-07-29',
    );

    final sr32IndianWorldGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr32_indian_world_gk_q27_32_candidates.json',
      sourceId: 'SR-32',
      examName: 'Assistant Town Planner (Town Planning Department) Comp. Exam - 2022 — GK & Concerned Subject',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/32.gk.pdf',
      expectedCount: 4,
      expectedMaxQuestionNumber: 32,
      expectedQuestionNumbers: const <int>{27, 30, 31, 32},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-06-24',
    );

    final sr33IndianWorldGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr33_indian_world_gk_q1_37_candidates.json',
      sourceId: 'SR-33',
      examName: 'Assistant Engineer - Civil (Local Self Govt. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/33.%20gk.pdf',
      expectedCount: 12,
      expectedMaxQuestionNumber: 37,
      expectedQuestionNumbers: const <int>{1, 5, 14, 16, 17, 22, 25, 27, 28, 29, 30, 37},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-06-20',
    );

    final sr33ScienceRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr33_science_technology_q6_candidates.json',
      sourceId: 'SR-33',
      examName: 'Assistant Engineer - Civil (Local Self Govt. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/33.%20gk.pdf',
      expectedCount: 1,
      expectedMaxQuestionNumber: 40,
      expectedQuestionNumbers: const <int>{6},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-06-20',
    );

    final jloPaperIvRows = await _readSeriesGkAsset(
      'assets/question_bank/rpsc_jlo_2025_paper_iv_hindi_english_candidates.json',
      sourceId: 'JLO-P4',
      examName: 'RPSC Junior Legal Officer (Jaipur Development Authority Department) Competitive Examination 2025',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/manual-paper-intake/%20rpsc%20hindi%20english.pdf',
      expectedCount: 150,
      expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: const <int>{
        1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150
      },
      answerKeyStatus: 'MODEL_KEY_ONLY_FINAL_KEY_NOT_LOCATED',
    );

    final sr34IndianWorldGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr34_indian_world_gk_q29_57_candidates.json',
      sourceId: 'SR-34',
      examName: 'Senior Physical Education Teacher (Sec. Edu. Dept.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/34.%20gk.pdf',
      expectedCount: 27,
      expectedMaxQuestionNumber: 58,
      expectedQuestionNumbers: const <int>{29, 30, 31, 32, 33, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 52, 53, 54, 55, 56, 57, 58},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-01-24',
    );

    final sr34EducationalPsychologyRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr34_educational_psychology_q59_78_candidates.json',
      sourceId: 'SR-34',
      examName: 'Senior Physical Education Teacher (Sec. Edu. Dept.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/34.%20gk.pdf',
      expectedCount: 20,
      expectedMaxQuestionNumber: 78,
      expectedQuestionNumbers: const <int>{59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2025-01-24',
    );

    final sr35IndianWorldGkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr35_indian_world_gk_q8_q30_57_candidates.json',
      sourceId: 'SR-35',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/35.%20gk.pdf',
      expectedCount: 28,
      expectedMaxQuestionNumber: 57,
      expectedQuestionNumbers: const <int>{8, 30, 31, 32, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );

    final sr36GkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr36_q1_23_candidates.json',
      sourceId: 'SR-36',
      examName: 'Sr. Teacher (Sans. Edu. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf',
      expectedCount: 23,
      expectedMaxQuestionNumber: 23,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26',
    );

    final sr36GkNextRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr36_q24_34_candidates.json',
      sourceId: 'SR-36',
      examName: 'Sr. Teacher (Sans. Edu. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf',
      expectedCount: 11,
      expectedMaxQuestionNumber: 34,
      expectedQuestionNumbers: const <int>{24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26',
    );

    final sr36GkThirdRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr36_q35_56_candidates.json',
      sourceId: 'SR-36',
      examName: 'Sr. Teacher (Sans. Edu. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf',
      expectedCount: 22,
      expectedMaxQuestionNumber: 56,
      expectedQuestionNumbers: const <int>{35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26',
    );

    final sr36GkFourthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr36_q57_70_candidates.json',
      sourceId: 'SR-36',
      examName: 'Sr. Teacher (Sans. Edu. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf',
      expectedCount: 14,
      expectedMaxQuestionNumber: 70,
      expectedQuestionNumbers: const <int>{57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26',
    );

    final sr36GkFifthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr36_q71_100_candidates.json',
      sourceId: 'SR-36',
      examName: 'Sr. Teacher (Sans. Edu. Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/36.pdf',
      expectedCount: 30,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-12-26',
    );

    final sr37GkRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr37_q1_40_candidates.json',
      sourceId: 'SR-37',
      examName: 'Hospital Care Taker (Medical and Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf',
      expectedCount: 37,
      expectedMaxQuestionNumber: 37,
      expectedQuestionNumbers: const <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17',
    );

    final sr37GkSecondRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr37_q38_53_candidates.json',
      sourceId: 'SR-37',
      examName: 'Hospital Care Taker (Medical and Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf',
      expectedCount: 16,
      expectedMaxQuestionNumber: 53,
      expectedQuestionNumbers: const <int>{38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17',
    );

    final sr37GkThirdRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr37_q54_58_candidates.json',
      sourceId: 'SR-37',
      examName: 'Hospital Care Taker (Medical and Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf',
      expectedCount: 5,
      expectedMaxQuestionNumber: 58,
      expectedQuestionNumbers: const <int>{54, 55, 56, 57, 58},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17',
    );

    final sr37GkFourthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr37_q59_89_candidates.json',
      sourceId: 'SR-37',
      examName: 'Hospital Care Taker (Medical and Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf',
      expectedCount: 31,
      expectedMaxQuestionNumber: 89,
      expectedQuestionNumbers: const <int>{59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17',
    );

    final sr37GkFifthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr37_q90_100_candidates.json',
      sourceId: 'SR-37',
      examName: 'Hospital Care Taker (Medical and Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf',
      expectedCount: 11,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17',
    );

    final sr37GkSixthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr37_q101_105_candidates.json',
      sourceId: 'SR-37',
      examName: 'Hospital Care Taker (Medical and Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf',
      expectedCount: 5,
      expectedMaxQuestionNumber: 105,
      expectedQuestionNumbers: const <int>{101, 102, 103, 104, 105},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17',
    );

    final sr37GkSeventhRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr37_q106_115_candidates.json',
      sourceId: 'SR-37',
      examName: 'Hospital Care Taker (Medical and Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf',
      expectedCount: 10,
      expectedMaxQuestionNumber: 115,
      expectedQuestionNumbers: const <int>{106, 107, 108, 109, 110, 111, 112, 113, 114, 115},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17',
    );

    final sr37GkEighthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr37_q116_149_candidates.json',
      sourceId: 'SR-37',
      examName: 'Hospital Care Taker (Medical and Health Services Deptt.) Comp. Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/37.%20gk.pdf',
      expectedCount: 34,
      expectedMaxQuestionNumber: 149,
      expectedQuestionNumbers: const <int>{116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-10-17',
    );

    final sr30RajasthanGkSixthRows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q80_87_q96_100_candidates.json',
      sourceId: 'SR-30',
      examName: 'Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/30.%20gk.pdf',
      expectedCount: 13,
      expectedMaxQuestionNumber: 100,
      expectedQuestionNumbers: const <int>{80, 81, 82, 83, 84, 85, 86, 87, 96, 97, 98, 99, 100},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-29',
    );


    // These rows keep complete supplied topic labels, but no permanent
    // concept ID has been independently approved yet. Use local-review keys.
    Set<int> srQuestionRange(int start, int end, {Set<int> excluded = const <int>{}}) =>
        <int>{for (var n = start; n <= end; n++) if (!excluded.contains(n)) n};

    final sr41Q1To25Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr41_q1_25_candidates.json',
      sourceId: 'SR-41',
      examName: 'Lecturer (Sanskrit Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/41.%20gk.pdf',
      expectedCount: 25, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(1, 25),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-23',
    );
    final sr41Q26To74Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr41_q26_74_candidates.json',
      sourceId: 'SR-41',
      examName: 'Lecturer (Sanskrit Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/41.%20gk.pdf',
      expectedCount: 49, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(26, 74),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-23',
    );
    final sr42Q1To25Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr42_q1_25_candidates.json',
      sourceId: 'SR-42',
      examName: 'School Lecturer (School Education) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/42.%20gk.pdf',
      expectedCount: 24, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(1, 25, excluded: const <int>{20}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr42Q26To50Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr42_q26_50_candidates.json',
      sourceId: 'SR-42',
      examName: 'School Lecturer (School Education) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/42.%20gk.pdf',
      expectedCount: 24, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(26, 50, excluded: const <int>{34}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr42Q51To75Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr42_q51_75_candidates.json',
      sourceId: 'SR-42',
      examName: 'School Lecturer (School Education) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/42.%20gk.pdf',
      expectedCount: 24, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(51, 75, excluded: const <int>{71}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr43Q1To25Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr43_q1_25_candidates.json',
      sourceId: 'SR-43',
      examName: 'School Lecturer (School Education) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/43.%20gk.pdf',
      expectedCount: 23, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(1, 25, excluded: const <int>{7, 13}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr43Q26To50Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr43_q26_50_candidates.json',
      sourceId: 'SR-43',
      examName: 'School Lecturer (School Education) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/43.%20gk.pdf',
      expectedCount: 23, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(26, 50, excluded: const <int>{30, 42}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr43Q51To75Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr43_q51_75_candidates.json',
      sourceId: 'SR-43',
      examName: 'School Lecturer (School Education) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/43.%20gk.pdf',
      expectedCount: 24, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(51, 75, excluded: const <int>{71}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr44Q1To25Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr44_q1_25_candidates.json',
      sourceId: 'SR-44',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/44.%20gk.pdf',
      expectedCount: 25, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(1, 25),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr44Q26To50Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr44_q26_50_candidates.json',
      sourceId: 'SR-44',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/44.%20gk.pdf',
      expectedCount: 24, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(26, 50, excluded: const <int>{35}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr44Q51To75Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr44_q51_75_candidates.json',
      sourceId: 'SR-44',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/44.%20gk.pdf',
      expectedCount: 24, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(51, 75, excluded: const <int>{58}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-29',
    );
    final sr45Q1To30Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr45_q1_30_candidates.json',
      sourceId: 'SR-45',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/45.%20gk.pdf',
      expectedCount: 29, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(1, 30, excluded: const <int>{28}),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13',
    );
    final sr40Q1To5Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr40_q1_5_candidates.json',
      sourceId: 'SR-40',
      examName: 'Protection Officer (Women Empowerment Deptt.) Comp. Exam- 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf',
      expectedCount: 5, expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: srQuestionRange(1, 5),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10',
    );

    final sr45Q31To40Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr45_q31_40_candidates.json',
      sourceId: 'SR-45',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/45.%20gk.pdf',
      expectedCount: 10, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(31, 40),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13',
    );
    final sr40Q7To19Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr40_q7_19_candidates.json',
      sourceId: 'SR-40',
      examName: 'Protection Officer (Women Empowerment Deptt.) Comp. Exam- 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf',
      expectedCount: 13, expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: srQuestionRange(7, 19),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10',
    );

    final sr40Q20To30Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr40_q20_30_candidates.json',
      sourceId: 'SR-40',
      examName: 'Protection Officer (Women Empowerment Deptt.) Comp. Exam- 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf',
      expectedCount: 11, expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: srQuestionRange(20, 30),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10',
    );

    final sr40Q31To35Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr40_q31_35_candidates.json',
      sourceId: 'SR-40',
      examName: 'Protection Officer (Women Empowerment Deptt.) Comp. Exam- 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf',
      expectedCount: 5, expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: srQuestionRange(31, 35),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10',
    );

    final sr40Q36To40Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr40_q36_40_candidates.json',
      sourceId: 'SR-40',
      examName: 'Protection Officer (Women Empowerment Deptt.) Comp. Exam- 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf',
      expectedCount: 5, expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: srQuestionRange(36, 40),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10',
    );

    final sr40Q41To45Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr40_q41_45_candidates.json',
      sourceId: 'SR-40',
      examName: 'Protection Officer (Women Empowerment Deptt.) Comp. Exam- 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf',
      expectedCount: 5, expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: srQuestionRange(41, 45),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10',
    );

    final sr40Q46To49Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr40_q46_49_candidates.json',
      sourceId: 'SR-40',
      examName: 'Protection Officer (Women Empowerment Deptt.) Comp. Exam- 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/40%20gk.pdf',
      expectedCount: 4, expectedMaxQuestionNumber: 150,
      expectedQuestionNumbers: srQuestionRange(46, 49),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-01-10',
    );
    final sr45Q62To65Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr45_q62_65_candidates.json',
      sourceId: 'SR-45',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/45.%20gk.pdf',
      expectedCount: 4, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(62, 65),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13',
    );
    final sr45Q57To61Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr45_q57_61_candidates.json',
      sourceId: 'SR-45',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/45.%20gk.pdf',
      expectedCount: 5, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(57, 61),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13',
    );
    final sr45Q52To56Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr45_q52_56_candidates.json',
      sourceId: 'SR-45',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/45.%20gk.pdf',
      expectedCount: 5, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(52, 56),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13',
    );
    final sr45Q47To51Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr45_q47_51_candidates.json',
      sourceId: 'SR-45',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/45.%20gk.pdf',
      expectedCount: 5, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(47, 51),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13',
    );
    final sr45Q41To46Rows = await _readSeriesGkAsset(
      'assets/question_bank/gk_20_dec_2026_sr45_q41_46_candidates.json',
      sourceId: 'SR-45',
      examName: 'Lecturer (Secondary Education Deptt.) Competitive Exam - 2022',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/45.%20gk.pdf',
      expectedCount: 6, expectedMaxQuestionNumber: 75,
      expectedQuestionNumbers: srQuestionRange(41, 46),
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_KEY_2024-02-13',
    );


    final sr8SubjectDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectAssetPath));
    if (sr8SubjectDecoded is! Map<String, dynamic> ||
        sr8SubjectDecoded['items'] is! List ||
        sr8SubjectDecoded['candidate_count'] != 10 ||
        sr8SubjectDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectDecoded['live_database_write'] != false ||
        sr8SubjectDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject candidate asset review guard is invalid.');
    }

    final sr8SubjectRows = (sr8SubjectDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectRows.length != 10 ||
        sr8SubjectRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 41 ||
            item.questionNumber > 50 ||
            item.subject != 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 subject candidates must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr8SubjectNextDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectNextAssetPath));
    if (sr8SubjectNextDecoded is! Map<String, dynamic> ||
        sr8SubjectNextDecoded['items'] is! List ||
        sr8SubjectNextDecoded['candidate_count'] != 10 ||
        sr8SubjectNextDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectNextDecoded['live_database_write'] != false ||
        sr8SubjectNextDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject Q51-Q60 asset review guard is invalid.');
    }

    final sr8SubjectNextRows = (sr8SubjectNextDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectNextRows.length != 10 ||
        sr8SubjectNextRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectNextRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 51 ||
            item.questionNumber > 60 ||
            item.subject != 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 Q51-Q60 must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr8SubjectThirdDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectThirdAssetPath));
    if (sr8SubjectThirdDecoded is! Map<String, dynamic> ||
        sr8SubjectThirdDecoded['items'] is! List ||
        sr8SubjectThirdDecoded['candidate_count'] != 10 ||
        sr8SubjectThirdDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectThirdDecoded['live_database_write'] != false ||
        sr8SubjectThirdDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject Q61-Q70 asset review guard is invalid.');
    }

    final sr8SubjectThirdRows = (sr8SubjectThirdDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectThirdRows.length != 10 ||
        sr8SubjectThirdRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectThirdRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 61 ||
            item.questionNumber > 70 ||
            item.subject != 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 Q61-Q70 must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr8SubjectFourthDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectFourthAssetPath));
    if (sr8SubjectFourthDecoded is! Map<String, dynamic> ||
        sr8SubjectFourthDecoded['items'] is! List ||
        sr8SubjectFourthDecoded['candidate_count'] != 10 ||
        sr8SubjectFourthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectFourthDecoded['live_database_write'] != false ||
        sr8SubjectFourthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject Q71-Q80 asset review guard is invalid.');
    }

    final sr8SubjectFourthRows = (sr8SubjectFourthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectFourthRows.length != 10 ||
        sr8SubjectFourthRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectFourthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 71 ||
            item.questionNumber > 80 ||
            item.subject != 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 Q71-Q80 must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr8SubjectFifthDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectFifthAssetPath));
    if (sr8SubjectFifthDecoded is! Map<String, dynamic> ||
        sr8SubjectFifthDecoded['items'] is! List ||
        sr8SubjectFifthDecoded['candidate_count'] != 10 ||
        sr8SubjectFifthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectFifthDecoded['live_database_write'] != false ||
        sr8SubjectFifthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject Q81-Q90 asset review guard is invalid.');
    }

    final sr8SubjectFifthRows = (sr8SubjectFifthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectFifthRows.length != 10 ||
        sr8SubjectFifthRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectFifthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 81 ||
            item.questionNumber > 90 ||
            item.subject != 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 Q81-Q90 must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr8SubjectSixthDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectSixthAssetPath));
    if (sr8SubjectSixthDecoded is! Map<String, dynamic> ||
        sr8SubjectSixthDecoded['items'] is! List ||
        sr8SubjectSixthDecoded['candidate_count'] != 10 ||
        sr8SubjectSixthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectSixthDecoded['live_database_write'] != false ||
        sr8SubjectSixthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject Q91-Q100 asset review guard is invalid.');
    }

    final sr8SubjectSixthRows = (sr8SubjectSixthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectSixthRows.length != 10 ||
        sr8SubjectSixthRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectSixthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 91 ||
            item.questionNumber > 100 ||
            item.subject != 'आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 Q91-Q100 must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr8SubjectSeventhDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectSeventhAssetPath));
    if (sr8SubjectSeventhDecoded is! Map<String, dynamic> ||
        sr8SubjectSeventhDecoded['items'] is! List ||
        sr8SubjectSeventhDecoded['candidate_count'] != 10 ||
        sr8SubjectSeventhDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectSeventhDecoded['live_database_write'] != false ||
        sr8SubjectSeventhDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject Q101-Q110 asset review guard is invalid.');
    }

    final sr8SubjectSeventhRows = (sr8SubjectSeventhDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectSeventhRows.length != 10 ||
        sr8SubjectSeventhRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectSeventhRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 101 ||
            item.questionNumber > 110 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 Q101-Q110 must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr8SubjectEighthDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectEighthAssetPath));
    if (sr8SubjectEighthDecoded is! Map<String, dynamic> ||
        sr8SubjectEighthDecoded['items'] is! List ||
        sr8SubjectEighthDecoded['candidate_count'] != 10 ||
        sr8SubjectEighthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectEighthDecoded['live_database_write'] != false ||
        sr8SubjectEighthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject Q111-Q120 asset review guard is invalid.');
    }

    final sr8SubjectEighthRows = (sr8SubjectEighthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectEighthRows.length != 10 ||
        sr8SubjectEighthRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectEighthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 111 ||
            item.questionNumber > 120 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 Q111-Q120 must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr8SubjectNinthDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectNinthAssetPath));
    if (sr8SubjectNinthDecoded is! Map<String, dynamic> ||
        sr8SubjectNinthDecoded['items'] is! List ||
        sr8SubjectNinthDecoded['candidate_count'] != 10 ||
        sr8SubjectNinthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr8SubjectNinthDecoded['live_database_write'] != false ||
        sr8SubjectNinthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-8 subject Q121-Q130 asset review guard is invalid.');
    }

    final sr8SubjectNinthRows = (sr8SubjectNinthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    if (sr8SubjectNinthRows.length != 10 ||
        sr8SubjectNinthRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr8SubjectNinthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-8-Q') ||
            item.questionNumber < 121 ||
            item.questionNumber > 130 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-8 Q121-Q130 must be complete Hindi, four-option, final-key sourced and review-only.',
      );
    }

    final sr9Decoded = jsonDecode(await rootBundle.loadString(_sr9RajasthanGkAssetPath));
    if (sr9Decoded is! Map<String, dynamic> ||
        sr9Decoded['items'] is! List ||
        sr9Decoded['candidate_count'] != 40 ||
        sr9Decoded['review_status'] != 'NEEDS_REVIEW' ||
        sr9Decoded['live_database_write'] != false ||
        sr9Decoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-9 Rajasthan GK candidate asset review guard is invalid.');
    }
    final sr9Rows = (sr9Decoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr9Questions = <int>{
      1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
      21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    };
    final sr9QuestionNumbers = sr9Rows.map((item) => item.questionNumber).toSet();
    if (sr9Rows.length != 40 ||
        sr9Rows.map((item) => item.candidateId).toSet().length != 40 ||
        sr9QuestionNumbers.difference(expectedSr9Questions).isNotEmpty ||
        expectedSr9Questions.difference(sr9QuestionNumbers).isNotEmpty ||
        sr9Rows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-9-Q') ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.examName != 'RPSC Junior Chemist (PHED) Examination 2025' ||
            item.pdfPage < 2 ||
            item.pdfPage > 10 ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/9.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-9 must be unique Hindi four-option, page-located and review-only.');
    }

    final sr9ChemistryDecoded =
        jsonDecode(await rootBundle.loadString(_sr9ChemistryAssetPath));
    if (sr9ChemistryDecoded is! Map<String, dynamic> ||
        sr9ChemistryDecoded['items'] is! List ||
        sr9ChemistryDecoded['candidate_count'] != 10 ||
        sr9ChemistryDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr9ChemistryDecoded['live_database_write'] != false ||
        sr9ChemistryDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-9 Chemistry Q41-Q50 candidate asset review guard is invalid.');
    }
    final sr9ChemistryRows = (sr9ChemistryDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr9ChemistryQuestions = <int>{
      41, 42, 43, 44, 45, 46, 47, 48, 49, 50,
    };
    final sr9ChemistryQuestionNumbers =
        sr9ChemistryRows.map((item) => item.questionNumber).toSet();
    if (sr9ChemistryRows.length != 10 ||
        sr9ChemistryRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr9ChemistryQuestionNumbers.difference(expectedSr9ChemistryQuestions).isNotEmpty ||
        expectedSr9ChemistryQuestions.difference(sr9ChemistryQuestionNumbers).isNotEmpty ||
        sr9ChemistryRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-9-Q') ||
            item.subject != 'General Science' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.examName != 'RPSC Junior Chemist (PHED) Examination 2025' ||
            item.pdfPage < 10 ||
            item.pdfPage > 12 ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/9.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-9 Chemistry Q41-Q50 must be unique Hindi four-option, page-located review-only candidates.');
    }


    final sr9ChemistryNextDecoded =
        jsonDecode(await rootBundle.loadString(_sr9ChemistryNextAssetPath));
    if (sr9ChemistryNextDecoded is! Map<String, dynamic> ||
        sr9ChemistryNextDecoded['items'] is! List ||
        sr9ChemistryNextDecoded['candidate_count'] != 8 ||
        sr9ChemistryNextDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr9ChemistryNextDecoded['live_database_write'] != false ||
        sr9ChemistryNextDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-9 Chemistry Q51-Q60 review-candidate asset guard is invalid.');
    }
    final sr9ChemistryNextRows = (sr9ChemistryNextDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr9ChemistryNextQuestions = <int>{
      51, 52, 54, 55, 56, 58, 59, 60,
    };
    final sr9ChemistryNextQuestionNumbers =
        sr9ChemistryNextRows.map((item) => item.questionNumber).toSet();
    if (sr9ChemistryNextRows.length != 8 ||
        sr9ChemistryNextRows.map((item) => item.candidateId).toSet().length != 8 ||
        sr9ChemistryNextQuestionNumbers.difference(expectedSr9ChemistryNextQuestions).isNotEmpty ||
        expectedSr9ChemistryNextQuestions.difference(sr9ChemistryNextQuestionNumbers).isNotEmpty ||
        sr9ChemistryNextRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-9-Q') ||
            item.subject != 'General Science' ||
            item.topic != 'Chemistry' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.examName != 'RPSC Junior Chemist (PHED) Examination 2025' ||
            item.pdfPage < 12 ||
            item.pdfPage > 14 ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/9.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY_LISTED_OPTION_NOT_MATCHED_FINAL_KEY_NOT_LOCATED' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-9 Chemistry Q51-Q60 candidates must be eight unique Hindi four-option page-located review-only items; diagram/topic-gated questions stay out.');
    }

    final sr6GkDecoded = jsonDecode(await rootBundle.loadString(_sr6GkAssetPath));
    if (sr6GkDecoded is! Map<String, dynamic> ||
        sr6GkDecoded['items'] is! List ||
        sr6GkDecoded['candidate_count'] != 10 ||
        sr6GkDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr6GkDecoded['live_database_write'] != false ||
        sr6GkDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-6 GK candidate asset review guard is invalid.');
    }
    final sr6GkRows = (sr6GkDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr6Questions = <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
    final sr6QuestionNumbers = sr6GkRows.map((item) => item.questionNumber).toSet();
    if (sr6GkRows.length != 10 ||
        sr6GkRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr6QuestionNumbers.difference(expectedSr6Questions).isNotEmpty ||
        expectedSr6Questions.difference(sr6QuestionNumbers).isNotEmpty ||
        sr6GkRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-6-Q') ||
            item.examName != 'RPSC Sub Inspector / Platoon Commander Combined Competitive Examination 2025' ||
            item.pdfPage < 2 ||
            item.pdfPage > 4 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/6.gk') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-6 GK Q1-Q10 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr6GkNextDecoded =
        jsonDecode(await rootBundle.loadString(_sr6GkNextAssetPath));
    if (sr6GkNextDecoded is! Map<String, dynamic> ||
        sr6GkNextDecoded['items'] is! List ||
        sr6GkNextDecoded['candidate_count'] != 13 ||
        sr6GkNextDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr6GkNextDecoded['live_database_write'] != false ||
        sr6GkNextDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-6 GK Q11-Q24 candidate asset review guard is invalid.');
    }
    final sr6GkNextRows = (sr6GkNextDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr6NextQuestions = <int>{
      11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24,
    };
    final sr6NextQuestionNumbers =
        sr6GkNextRows.map((item) => item.questionNumber).toSet();
    if (sr6GkNextRows.length != 13 ||
        sr6GkNextRows.map((item) => item.candidateId).toSet().length != 13 ||
        sr6NextQuestionNumbers.difference(expectedSr6NextQuestions).isNotEmpty ||
        expectedSr6NextQuestions.difference(sr6NextQuestionNumbers).isNotEmpty ||
        sr6GkNextRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-6-Q') ||
            item.examName != 'RPSC Sub Inspector / Platoon Commander Combined Competitive Examination 2025' ||
            item.pdfPage < 4 ||
            item.pdfPage > 8 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/6.gk') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-6 GK Q11-Q24 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr6GkThirdDecoded =
        jsonDecode(await rootBundle.loadString(_sr6GkThirdAssetPath));
    if (sr6GkThirdDecoded is! Map<String, dynamic> ||
        sr6GkThirdDecoded['items'] is! List ||
        sr6GkThirdDecoded['candidate_count'] != 12 ||
        sr6GkThirdDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr6GkThirdDecoded['live_database_write'] != false ||
        sr6GkThirdDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-6 GK Q25-Q37 candidate asset review guard is invalid.');
    }
    final sr6GkThirdRows = (sr6GkThirdDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr6ThirdQuestions = <int>{
      25, 26, 27, 28, 29, 30, 31, 32, 34, 35, 36, 37,
    };
    final sr6ThirdQuestionNumbers =
        sr6GkThirdRows.map((item) => item.questionNumber).toSet();
    if (sr6GkThirdRows.length != 12 ||
        sr6GkThirdRows.map((item) => item.candidateId).toSet().length != 12 ||
        sr6ThirdQuestionNumbers.difference(expectedSr6ThirdQuestions).isNotEmpty ||
        expectedSr6ThirdQuestions.difference(sr6ThirdQuestionNumbers).isNotEmpty ||
        sr6GkThirdRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-6-Q') ||
            item.examName != 'RPSC Sub Inspector / Platoon Commander Combined Competitive Examination 2025' ||
            item.pdfPage < 9 ||
            item.pdfPage > 13 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/6.gk') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-6 GK Q25-Q37 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr6GkFourthDecoded =
        jsonDecode(await rootBundle.loadString(_sr6GkFourthAssetPath));
    if (sr6GkFourthDecoded is! Map<String, dynamic> ||
        sr6GkFourthDecoded['items'] is! List ||
        sr6GkFourthDecoded['candidate_count'] != 3 ||
        sr6GkFourthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr6GkFourthDecoded['live_database_write'] != false ||
        sr6GkFourthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-6 GK Q38-Q40 candidate asset review guard is invalid.');
    }
    final sr6GkFourthRows = (sr6GkFourthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr6FourthQuestions = <int>{38, 39, 40};
    final sr6FourthQuestionNumbers =
        sr6GkFourthRows.map((item) => item.questionNumber).toSet();
    if (sr6GkFourthRows.length != 3 ||
        sr6GkFourthRows.map((item) => item.candidateId).toSet().length != 3 ||
        sr6FourthQuestionNumbers.difference(expectedSr6FourthQuestions).isNotEmpty ||
        expectedSr6FourthQuestions.difference(sr6FourthQuestionNumbers).isNotEmpty ||
        sr6GkFourthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-6-Q') ||
            item.examName != 'RPSC Sub Inspector / Platoon Commander Combined Competitive Examination 2025' ||
            item.pdfPage != 14 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/6.gk') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-6 GK Q38-Q40 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr6GkHeldDecoded =
        jsonDecode(await rootBundle.loadString(_sr6GkHeldAssetPath));
    if (sr6GkHeldDecoded is! Map<String, dynamic> ||
        sr6GkHeldDecoded['items'] is! List ||
        sr6GkHeldDecoded['candidate_count'] != 2 ||
        sr6GkHeldDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr6GkHeldDecoded['live_database_write'] != false ||
        sr6GkHeldDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-6 GK Q20/Q33 candidate asset review guard is invalid.');
    }
    final sr6GkHeldRows = (sr6GkHeldDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr6HeldQuestions = <int>{20, 33};
    final sr6HeldQuestionNumbers =
        sr6GkHeldRows.map((item) => item.questionNumber).toSet();
    if (sr6GkHeldRows.length != 2 ||
        sr6GkHeldRows.map((item) => item.candidateId).toSet().length != 2 ||
        sr6HeldQuestionNumbers.difference(expectedSr6HeldQuestions).isNotEmpty ||
        expectedSr6HeldQuestions.difference(sr6HeldQuestionNumbers).isNotEmpty ||
        sr6GkHeldRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-6-Q') ||
            item.examName != 'RPSC Sub Inspector / Platoon Commander Combined Competitive Examination 2025' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/6.gk') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-6 GK Q20/Q33 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr7GkDecoded = jsonDecode(await rootBundle.loadString(_sr7GkAssetPath));
    if (sr7GkDecoded is! Map<String, dynamic> ||
        sr7GkDecoded['items'] is! List ||
        sr7GkDecoded['candidate_count'] != 10 ||
        sr7GkDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr7GkDecoded['live_database_write'] != false ||
        sr7GkDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-7 GK Q1-Q10 candidate asset review guard is invalid.');
    }
    final sr7GkRows = (sr7GkDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr7Questions = <int>{1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
    final sr7QuestionNumbers = sr7GkRows.map((item) => item.questionNumber).toSet();
    if (sr7GkRows.length != 10 ||
        sr7GkRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr7QuestionNumbers.difference(expectedSr7Questions).isNotEmpty ||
        expectedSr7Questions.difference(sr7QuestionNumbers).isNotEmpty ||
        sr7GkRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-7-Q') ||
            item.examName != 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — Group A' ||
            item.pdfPage < 2 ||
            item.pdfPage > 3 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/7.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-7 GK Q1-Q10 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr7GkNextDecoded =
        jsonDecode(await rootBundle.loadString(_sr7GkNextAssetPath));
    if (sr7GkNextDecoded is! Map<String, dynamic> ||
        sr7GkNextDecoded['items'] is! List ||
        sr7GkNextDecoded['candidate_count'] != 10 ||
        sr7GkNextDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr7GkNextDecoded['live_database_write'] != false ||
        sr7GkNextDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-7 GK Q11-Q20 candidate asset review guard is invalid.');
    }
    final sr7GkNextRows = (sr7GkNextDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr7NextQuestions = <int>{
      11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
    };
    final sr7NextQuestionNumbers =
        sr7GkNextRows.map((item) => item.questionNumber).toSet();
    if (sr7GkNextRows.length != 10 ||
        sr7GkNextRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr7NextQuestionNumbers.difference(expectedSr7NextQuestions).isNotEmpty ||
        expectedSr7NextQuestions.difference(sr7NextQuestionNumbers).isNotEmpty ||
        sr7GkNextRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-7-Q') ||
            item.examName != 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — Group A' ||
            item.pdfPage < 4 ||
            item.pdfPage > 5 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/7.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-7 GK Q11-Q20 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr7GkThirdDecoded =
        jsonDecode(await rootBundle.loadString(_sr7GkThirdAssetPath));
    if (sr7GkThirdDecoded is! Map<String, dynamic> ||
        sr7GkThirdDecoded['items'] is! List ||
        sr7GkThirdDecoded['candidate_count'] != 10 ||
        sr7GkThirdDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr7GkThirdDecoded['live_database_write'] != false ||
        sr7GkThirdDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-7 GK Q21-Q30 candidate asset review guard is invalid.');
    }
    final sr7GkThirdRows = (sr7GkThirdDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr7ThirdQuestions = <int>{
      21, 22, 23, 24, 25, 26, 27, 28, 29, 30,
    };
    final sr7ThirdQuestionNumbers =
        sr7GkThirdRows.map((item) => item.questionNumber).toSet();
    if (sr7GkThirdRows.length != 10 ||
        sr7GkThirdRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr7ThirdQuestionNumbers.difference(expectedSr7ThirdQuestions).isNotEmpty ||
        expectedSr7ThirdQuestions.difference(sr7ThirdQuestionNumbers).isNotEmpty ||
        sr7GkThirdRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-7-Q') ||
            item.examName != 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — Group A' ||
            item.pdfPage < 6 ||
            item.pdfPage > 7 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/7.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-7 GK Q21-Q30 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr7GkFourthDecoded =
        jsonDecode(await rootBundle.loadString(_sr7GkFourthAssetPath));
    if (sr7GkFourthDecoded is! Map<String, dynamic> ||
        sr7GkFourthDecoded['items'] is! List ||
        sr7GkFourthDecoded['candidate_count'] != 10 ||
        sr7GkFourthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr7GkFourthDecoded['live_database_write'] != false ||
        sr7GkFourthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-7 GK Q31-Q40 candidate asset review guard is invalid.');
    }
    final sr7GkFourthRows = (sr7GkFourthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr7FourthQuestions = <int>{
      31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    };
    final sr7FourthQuestionNumbers =
        sr7GkFourthRows.map((item) => item.questionNumber).toSet();
    if (sr7GkFourthRows.length != 10 ||
        sr7GkFourthRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr7FourthQuestionNumbers.difference(expectedSr7FourthQuestions).isNotEmpty ||
        expectedSr7FourthQuestions.difference(sr7FourthQuestionNumbers).isNotEmpty ||
        sr7GkFourthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-7-Q') ||
            item.examName != 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — Group A' ||
            item.pdfPage < 7 ||
            item.pdfPage > 9 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/7.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-7 GK Q31-Q40 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr7GkFifthDecoded =
        jsonDecode(await rootBundle.loadString(_sr7GkFifthAssetPath));
    if (sr7GkFifthDecoded is! Map<String, dynamic> ||
        sr7GkFifthDecoded['items'] is! List ||
        sr7GkFifthDecoded['candidate_count'] != 10 ||
        sr7GkFifthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr7GkFifthDecoded['live_database_write'] != false ||
        sr7GkFifthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-7 GK Q41-Q50 candidate asset review guard is invalid.');
    }
    final sr7GkFifthRows = (sr7GkFifthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr7FifthQuestions = <int>{
      41, 42, 43, 44, 45, 46, 47, 48, 49, 50,
    };
    final sr7FifthQuestionNumbers =
        sr7GkFifthRows.map((item) => item.questionNumber).toSet();
    if (sr7GkFifthRows.length != 10 ||
        sr7GkFifthRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr7FifthQuestionNumbers.difference(expectedSr7FifthQuestions).isNotEmpty ||
        expectedSr7FifthQuestions.difference(sr7FifthQuestionNumbers).isNotEmpty ||
        sr7GkFifthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-7-Q') ||
            item.examName != 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — Group A' ||
            item.pdfPage < 9 ||
            item.pdfPage > 12 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/7.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-7 GK Q41-Q50 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr7GkSixthDecoded =
        jsonDecode(await rootBundle.loadString(_sr7GkSixthAssetPath));
    if (sr7GkSixthDecoded is! Map<String, dynamic> ||
        sr7GkSixthDecoded['items'] is! List ||
        sr7GkSixthDecoded['candidate_count'] != 10 ||
        sr7GkSixthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr7GkSixthDecoded['live_database_write'] != false ||
        sr7GkSixthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-7 GK Q51-Q60 candidate asset review guard is invalid.');
    }
    final sr7GkSixthRows = (sr7GkSixthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr7SixthQuestions = <int>{
      51, 52, 53, 54, 55, 56, 57, 58, 59, 60,
    };
    final sr7SixthQuestionNumbers =
        sr7GkSixthRows.map((item) => item.questionNumber).toSet();
    if (sr7GkSixthRows.length != 10 ||
        sr7GkSixthRows.map((item) => item.candidateId).toSet().length != 10 ||
        sr7SixthQuestionNumbers.difference(expectedSr7SixthQuestions).isNotEmpty ||
        expectedSr7SixthQuestions.difference(sr7SixthQuestionNumbers).isNotEmpty ||
        sr7GkSixthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-7-Q') ||
            item.examName != 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — Group A' ||
            item.pdfPage < 13 ||
            item.pdfPage > 14 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/7.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-7 GK Q51-Q60 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr7GkSeventhDecoded =
        jsonDecode(await rootBundle.loadString(_sr7GkSeventhAssetPath));
    if (sr7GkSeventhDecoded is! Map<String, dynamic> ||
        sr7GkSeventhDecoded['items'] is! List ||
        sr7GkSeventhDecoded['candidate_count'] != 20 ||
        sr7GkSeventhDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr7GkSeventhDecoded['live_database_write'] != false ||
        sr7GkSeventhDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-7 GK Q61-Q80 candidate asset review guard is invalid.');
    }
    final sr7GkSeventhRows = (sr7GkSeventhDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr7SeventhQuestions = <int>{
      61, 62, 63, 64, 65, 66, 67, 68, 69, 70,
      71, 72, 73, 74, 75, 76, 77, 78, 79, 80,
    };
    final sr7SeventhQuestionNumbers =
        sr7GkSeventhRows.map((item) => item.questionNumber).toSet();
    if (sr7GkSeventhRows.length != 20 ||
        sr7GkSeventhRows.map((item) => item.candidateId).toSet().length != 20 ||
        sr7SeventhQuestionNumbers.difference(expectedSr7SeventhQuestions).isNotEmpty ||
        expectedSr7SeventhQuestions.difference(sr7SeventhQuestionNumbers).isNotEmpty ||
        sr7GkSeventhRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-7-Q') ||
            item.examName != 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — Group A' ||
            item.pdfPage < 15 ||
            item.pdfPage > 18 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/7.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-7 GK Q61-Q80 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr7GkEighthDecoded =
        jsonDecode(await rootBundle.loadString(_sr7GkEighthAssetPath));
    if (sr7GkEighthDecoded is! Map<String, dynamic> ||
        sr7GkEighthDecoded['items'] is! List ||
        sr7GkEighthDecoded['candidate_count'] != 20 ||
        sr7GkEighthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr7GkEighthDecoded['live_database_write'] != false ||
        sr7GkEighthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-7 GK Q81-Q100 candidate asset review guard is invalid.');
    }
    final sr7GkEighthRows = (sr7GkEighthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr7EighthQuestions = <int>{
      81, 82, 83, 84, 85, 86, 87, 88, 89, 90,
      91, 92, 93, 94, 95, 96, 97, 98, 99, 100,
    };
    final sr7EighthQuestionNumbers =
        sr7GkEighthRows.map((item) => item.questionNumber).toSet();
    if (sr7GkEighthRows.length != 20 ||
        sr7GkEighthRows.map((item) => item.candidateId).toSet().length != 20 ||
        sr7EighthQuestionNumbers.difference(expectedSr7EighthQuestions).isNotEmpty ||
        expectedSr7EighthQuestions.difference(sr7EighthQuestionNumbers).isNotEmpty ||
        sr7GkEighthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-7-Q') ||
            item.examName != 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — Group A' ||
            item.pdfPage < 19 ||
            item.pdfPage > 23 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/7.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-7 GK Q81-Q100 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr10GkDecoded = jsonDecode(await rootBundle.loadString(_sr10GkAssetPath));
    if (sr10GkDecoded is! Map<String, dynamic> ||
        sr10GkDecoded['items'] is! List ||
        sr10GkDecoded['candidate_count'] != 20 ||
        sr10GkDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr10GkDecoded['live_database_write'] != false ||
        sr10GkDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-10 GK Q1-Q20 candidate asset review guard is invalid.');
    }
    final sr10GkRows = (sr10GkDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr10Questions = <int>{
      1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
      11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
    };
    final sr10QuestionNumbers = sr10GkRows.map((item) => item.questionNumber).toSet();
    if (sr10GkRows.length != 20 ||
        sr10GkRows.map((item) => item.candidateId).toSet().length != 20 ||
        sr10QuestionNumbers.difference(expectedSr10Questions).isNotEmpty ||
        expectedSr10Questions.difference(sr10QuestionNumbers).isNotEmpty ||
        sr10GkRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-10-Q') ||
            item.examName != 'RPSC Lecturer & Coach (Sec. Edu. Deptt.) Competitive Examination 2025 — G.K. Group-D' ||
            item.pdfPage < 2 ||
            item.pdfPage > 5 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/10.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-10 GK Q1-Q20 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr10GkNextDecoded =
        jsonDecode(await rootBundle.loadString(_sr10GkNextAssetPath));
    if (sr10GkNextDecoded is! Map<String, dynamic> ||
        sr10GkNextDecoded['items'] is! List ||
        sr10GkNextDecoded['candidate_count'] != 20 ||
        sr10GkNextDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr10GkNextDecoded['live_database_write'] != false ||
        sr10GkNextDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-10 GK Q21-Q40 candidate asset review guard is invalid.');
    }
    final sr10GkNextRows = (sr10GkNextDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr10NextQuestions = <int>{
      21, 22, 23, 24, 25, 26, 27, 28, 29, 30,
      31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    };
    final sr10NextQuestionNumbers =
        sr10GkNextRows.map((item) => item.questionNumber).toSet();
    if (sr10GkNextRows.length != 20 ||
        sr10GkNextRows.map((item) => item.candidateId).toSet().length != 20 ||
        sr10NextQuestionNumbers.difference(expectedSr10NextQuestions).isNotEmpty ||
        expectedSr10NextQuestions.difference(sr10NextQuestionNumbers).isNotEmpty ||
        sr10GkNextRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-10-Q') ||
            item.examName != 'RPSC Lecturer & Coach (Sec. Edu. Deptt.) Competitive Examination 2025 — G.K. Group-D' ||
            item.pdfPage < 5 ||
            item.pdfPage > 9 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/10.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-10 GK Q21-Q40 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr10GkThirdDecoded =
        jsonDecode(await rootBundle.loadString(_sr10GkThirdAssetPath));
    if (sr10GkThirdDecoded is! Map<String, dynamic> ||
        sr10GkThirdDecoded['items'] is! List ||
        sr10GkThirdDecoded['candidate_count'] != 19 ||
        sr10GkThirdDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr10GkThirdDecoded['live_database_write'] != false ||
        sr10GkThirdDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
        (sr10GkThirdDecoded['paper_inventory'] is! Map ||
            (sr10GkThirdDecoded['paper_inventory'] as Map)['deleted_question_numbers'] is! List ||
            !(sr10GkThirdDecoded['paper_inventory']['deleted_question_numbers'] as List).contains(55))) {
      throw const FormatException('SR-10 GK Q41-Q60 candidate asset review/deleted-question guard is invalid.');
    }
    final sr10GkThirdRows = (sr10GkThirdDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr10ThirdQuestions = <int>{
      41, 42, 43, 44, 45, 46, 47, 48, 49, 50,
      51, 52, 53, 54, 56, 57, 58, 59, 60,
    };
    final sr10ThirdQuestionNumbers =
        sr10GkThirdRows.map((item) => item.questionNumber).toSet();
    if (sr10GkThirdRows.length != 19 ||
        sr10GkThirdRows.map((item) => item.candidateId).toSet().length != 19 ||
        sr10ThirdQuestionNumbers.difference(expectedSr10ThirdQuestions).isNotEmpty ||
        expectedSr10ThirdQuestions.difference(sr10ThirdQuestionNumbers).isNotEmpty ||
        sr10GkThirdRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-10-Q') ||
            item.examName != 'RPSC Lecturer & Coach (Sec. Edu. Deptt.) Competitive Examination 2025 — G.K. Group-D' ||
            item.pdfPage < 10 ||
            item.pdfPage > 14 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/10.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-10 GK Q41-Q60 must include only 19 active, unique, Hindi four-option review candidates.');
    }

    final sr10GkFourthDecoded =
        jsonDecode(await rootBundle.loadString(_sr10GkFourthAssetPath));
    if (sr10GkFourthDecoded is! Map<String, dynamic> ||
        sr10GkFourthDecoded['items'] is! List ||
        sr10GkFourthDecoded['candidate_count'] != 20 ||
        sr10GkFourthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr10GkFourthDecoded['live_database_write'] != false ||
        sr10GkFourthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-10 GK Q61-Q80 candidate asset review guard is invalid.');
    }
    final sr10GkFourthRows = (sr10GkFourthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr10FourthQuestions = <int>{
      61, 62, 63, 64, 65, 66, 67, 68, 69, 70,
      71, 72, 73, 74, 75, 76, 77, 78, 79, 80,
    };
    final sr10FourthQuestionNumbers =
        sr10GkFourthRows.map((item) => item.questionNumber).toSet();
    if (sr10GkFourthRows.length != 20 ||
        sr10GkFourthRows.map((item) => item.candidateId).toSet().length != 20 ||
        sr10FourthQuestionNumbers.difference(expectedSr10FourthQuestions).isNotEmpty ||
        expectedSr10FourthQuestions.difference(sr10FourthQuestionNumbers).isNotEmpty ||
        sr10GkFourthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-10-Q') ||
            item.examName != 'RPSC Lecturer & Coach (Sec. Edu. Deptt.) Competitive Examination 2025 — G.K. Group-D' ||
            item.pdfPage < 14 ||
            item.pdfPage > 18 ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/10.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-10 GK Q61-Q80 must be unique Hindi four-option, page-located and review-only candidates.');
    }

    final sr10GkFifthDecoded =
        jsonDecode(await rootBundle.loadString(_sr10GkFifthAssetPath));
    if (sr10GkFifthDecoded is! Map<String, dynamic> ||
        sr10GkFifthDecoded['items'] is! List ||
        sr10GkFifthDecoded['candidate_count'] != 20 ||
        sr10GkFifthDecoded['review_status'] != 'NEEDS_REVIEW' ||
        sr10GkFifthDecoded['live_database_write'] != false ||
        sr10GkFifthDecoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('SR-10 GK Q81-Q100 candidate asset review guard is invalid.');
    }
    final sr10GkFifthRows = (sr10GkFifthDecoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    const expectedSr10FifthQuestions = <int>{
      81, 82, 83, 84, 85, 86, 87, 88, 89, 90,
      91, 92, 93, 94, 95, 96, 97, 98, 99, 100,
    };
    final sr10FifthQuestionNumbers =
        sr10GkFifthRows.map((item) => item.questionNumber).toSet();
    if (sr10GkFifthRows.length != 20 ||
        sr10GkFifthRows.map((item) => item.candidateId).toSet().length != 20 ||
        sr10FifthQuestionNumbers.difference(expectedSr10FifthQuestions).isNotEmpty ||
        expectedSr10FifthQuestions.difference(sr10FifthQuestionNumbers).isNotEmpty ||
        sr10GkFifthRows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-10-Q') ||
            item.examName != 'RPSC Lecturer & Coach (Sec. Edu. Deptt.) Competitive Examination 2025 — G.K. Group-D' ||
            item.pdfPage < 19 ||
            item.pdfPage > 23 ||
            item.subject != 'Education Psychology' ||
            item.conceptId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith('https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/10.') ||
            item.answerKeyStatus != 'OFFICIAL_RPSC_FINAL_KEY_2026-12-08' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException('SR-10 GK Q81-Q100 must be Education Psychology, unique Hindi four-option and review-only candidates.');
    }

    final sr1GkRows = await _readSeriesGkAsset(
      _sr1GkAssetPath,
      sourceId: 'SR-1',
      examName: 'RPSC Assistant Statistical Officer (Economics and Statistics Department) Examination 2024',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/1.',
      expectedCount: 99,
      expectedMaxQuestionNumber: 100,
      excludedQuestionNumbers: const <int>{52},
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-06-29',
    );

    final sr3GkRows = await _readSeriesGkAsset(
      _sr3GkAssetPath,
      sourceId: 'SR-3',
      examName: 'RPSC Lecturer (Ayush Department) CBRT Examination 2025',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/3.',
      answerKeyStatus: 'RPSC_FINAL_ANSWER_KEY',
    );
    final sr4GkRows = await _readSeriesGkAsset(
      _sr4GkAssetPath,
      sourceId: 'SR-4',
      examName: 'RPSC Lecturer (Ayush Department) CBRT Examination 2025',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/4.',
      answerKeyStatus: 'RPSC_FINAL_ANSWER_KEY_WITH_Q139_DELETED',
    );

    final sr2RawReviewRows = await _readRawOcrReviewAsset(
      _sr2RawReviewAssetPath,
      expectedCount: 149,
      expectedMaxQuestionNumber: 150,
      excludedQuestionNumbers: const <int>{25},
      sourcePathPrefix:
          'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/2.%20gk%20%20RPSC%2020%20Dec%202026.pdf',
    );
    final sr3AyushReviewRows = await _readAyushSubjectReviewAsset(
      _sr3AyushReviewAssetPath,
      sourceId: 'SR-3',
      paperName: 'Lecturer Shalakya Tantra',
      expectedCount: 110,
      excludedQuestionNumbers: const <int>{},
      sourcePathPrefix:
          'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/3.%20gk%2020%20dec%2026.pdf',
    );
    final sr4AyushReviewRows = await _readAyushSubjectReviewAsset(
      _sr4AyushReviewAssetPath,
      sourceId: 'SR-4',
      paperName: 'Lecturer Swasthvritta',
      expectedCount: 109,
      excludedQuestionNumbers: const <int>{139},
      sourcePathPrefix:
          'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/4.gk%2020%20Dec%2026%20.pdf',
    );

    final allRows = <LocalPreviousPaperCandidate>[
      ...sr2RawReviewRows,
      ...sr3AyushReviewRows,
      ...sr4AyushReviewRows,
      ...rows,
      ...sr1GkRows,
      ...sr3GkRows,
      ...sr4GkRows,
      ...sr9Rows,
      ...sr9ChemistryRows,
      ...sr9ChemistryNextRows,
      ...sr6GkRows,
      ...sr6GkNextRows,
      ...sr6GkThirdRows,
      ...sr6GkFourthRows,
      ...sr6GkHeldRows,
      ...sr7GkRows,
      ...sr7GkNextRows,
      ...sr7GkThirdRows,
      ...sr7GkFourthRows,
      ...sr7GkFifthRows,
      ...sr7GkSixthRows,
      ...sr7GkSeventhRows,
      ...sr7GkEighthRows,
      ...sr10GkRows,
      ...sr10GkNextRows,
      ...sr10GkThirdRows,
      ...sr10GkFourthRows,
      ...sr10GkFifthRows,
      ...sr8Rows,
      ...sr11GkRows,
      ...sr12GkRows,
      ...sr15GkRows,
      ...sr13GkRows,
      ...sr14GkRows,
      ...sr8SubjectRows,
      ...sr8SubjectNextRows,
      ...sr8SubjectThirdRows,
      ...sr8SubjectFourthRows,
      ...sr8SubjectFifthRows,
      ...sr8SubjectSixthRows,
      ...sr8SubjectSeventhRows,
      ...sr8SubjectEighthRows,
      ...sr8SubjectNinthRows,

      ...sr16GkRows,
      ...sr17GkRows,
      ...sr18GkRows,
      ...sr19Rows,
      ...sr20Rows,
      ...sr21Rows,
      ...sr21Q21To30Rows,
      ...sr21Q31To40Rows,
      ...sr21Q41To50Rows,
      ...sr21Q44To60Rows,
      ...sr22Rows,
      ...sr23Rows,
      ...sr24Rows,
      ...sr25Rows,
      ...sr26GkRows,
      ...sr26GkNextRows,
      ...sr26GkThirdRows,
      ...sr26GkFourthRows,
      ...sr26GkFifthRows,
      ...sr26GkSixthRows,
      ...sr26GkSeventhRows,
      ...sr26GkEighthRows,
      ...sr26GkNinthRows,
      ...sr26GkTenthRows,
      ...sr27GkFirstRows,
      ...sr27GkSecondRows,
      ...sr27GkThirdRows,
      ...sr27GkFourthRows,
      ...sr27GkFifthRows,
      ...sr27GkSixthRows,
      ...sr27StatisticsSeventhRows,
      ...sr27StatisticsEighthRows,
      ...sr27StatisticsNinthRows,
      ...sr27StatisticsTenthRows,
      ...sr27MathsEleventhRows,
      ...sr27MathsTwelfthRows,
      ...sr27MathsThirteenthRows,
      ...sr27MathsFourteenthRows,
      ...sr27MathsFifteenthRows,
      ...sr28GkFirstRows,
      ...sr28GkSecondRows,
      ...sr28StatisticsThirdRows,
      ...sr28StatisticsFourthRows,
      ...sr28StatisticsFifthRows,
      ...sr28StatisticsSixthRows,
      ...sr28StatisticsSeventhRows,
      ...sr28GkEighthRows,
      ...sr28GkNinthRows,
      ...sr28GkTenthRows,
      ...sr29GkFirstRows,
      ...sr29GkSecondRows,
      ...sr29GkThirdRows,
      ...sr29GkFourthRows,
      ...sr29GkFifthRows,
      ...sr29GkSixthRows,
      ...sr29GkSeventhRows,
      ...sr29GkEighthRows,
      ...sr29GkNinthRows,
      ...sr29GkTenthRows,
      ...sr29GkEleventhRows,
      ...sr29GkTwelfthRows,
      ...sr30RajasthanGkFirstRows,
      ...sr30RajasthanGkSecondRows,
      ...sr30RajasthanGkThirdRows,
      ...sr30RajasthanGkFourthRows,
      ...sr30RajasthanGkFifthRows,
      ...sr30RajasthanGkSixthRows,
      ...sr30IndianWorldGkRows,
      ...sr30OtherSectionRows,
      ...sr29IndianWorldGkRows,
      ...sr31IndianWorldGkRows,
      ...sr32IndianWorldGkRows,
      ...sr33IndianWorldGkRows,
      ...sr33ScienceRows,
      ...jloPaperIvRows,
      ...sr34IndianWorldGkRows,
      ...sr34EducationalPsychologyRows,
      ...sr35IndianWorldGkRows,
      ...sr31RajasthanGkRows,
      ...sr31FoodSafetyRows,
      ...sr31FoodSafetyQ44To49Rows,
      ...sr31FoodSafetyQ51To71Rows,
      ...sr31FoodSafetyQ73To79Rows,
      ...sr31FoodSafetyQ80To100Rows,
      ...sr31FoodSafetyQ101To105Rows,
      ...sr31FoodSafetyQ107To129Rows,
      ...sr31FoodSafetyQ131To150Rows,
      ...sr32RajasthanGkRows,
      ...sr33RajasthanGkRows,
      ...sr34RajasthanGkRows,
      ...sr35RajasthanGkRows,
      ...sr36GkRows,
      ...sr36GkNextRows,
      ...sr36GkThirdRows,
      ...sr36GkFourthRows,
      ...sr36GkFifthRows,
      ...sr37GkRows,
      ...sr37GkSecondRows,
      ...sr37GkThirdRows,
      ...sr37GkFourthRows,
      ...sr37GkFifthRows,
      ...sr37GkSixthRows,
      ...sr37GkSeventhRows,
      ...sr37GkEighthRows,
      ...sr41Q1To25Rows,
      ...sr41Q26To74Rows,
      ...sr42Q1To25Rows,
      ...sr42Q26To50Rows,
      ...sr42Q51To75Rows,
      ...sr43Q1To25Rows,
      ...sr43Q26To50Rows,
      ...sr43Q51To75Rows,
      ...sr44Q1To25Rows,
      ...sr44Q26To50Rows,
      ...sr44Q51To75Rows,
      ...sr45Q1To30Rows,
      ...sr40Q1To5Rows,
      ...sr45Q31To40Rows,
      ...sr40Q7To19Rows,
      ...sr40Q20To30Rows,
      ...sr40Q31To35Rows,
      ...sr40Q36To40Rows,
      ...sr40Q41To45Rows,
      ...sr40Q46To49Rows,
      ...sr45Q62To65Rows,
      ...sr45Q57To61Rows,
      ...sr45Q52To56Rows,
      ...sr45Q47To51Rows,
      ...sr45Q41To46Rows,
    ];
    final allIds = allRows.map((item) => item.candidateId).toSet();
    if (allIds.length != allRows.length) {
      throw const FormatException('Previous-paper candidate IDs must be unique across all assets.');
    }
    return List.unmodifiable(allRows);
  }
  static Future<List<LocalPreviousPaperCandidate>> _readRawOcrReviewAsset(
    String assetPath, {
    required int expectedCount,
    required int expectedMaxQuestionNumber,
    required Set<int> excludedQuestionNumbers,
    required String sourcePathPrefix,
  }) async {
    final decoded = jsonDecode(await rootBundle.loadString(assetPath));
    if (decoded is! Map<String, dynamic> ||
        decoded['items'] is! List ||
        decoded['candidate_count'] != expectedCount ||
        decoded['review_status'] != 'NEEDS_REVIEW' ||
        decoded['live_database_write'] != false ||
        decoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw const FormatException('Raw OCR review asset metadata is invalid.');
    }
    final rows = (decoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    final numbers = rows.map((item) => item.questionNumber).toSet();
    final expectedNumbers = Set<int>.from(
      List<int>.generate(expectedMaxQuestionNumber, (index) => index + 1),
    )..removeAll(excludedQuestionNumbers);
    if (rows.length != expectedCount ||
        rows.map((item) => item.candidateId).toSet().length != expectedCount ||
        numbers.length != expectedCount ||
        numbers.difference(expectedNumbers).isNotEmpty ||
        expectedNumbers.difference(numbers).isNotEmpty ||
        rows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-SR-2-Q') ||
            item.conceptId.isNotEmpty ||
            !item.canonicalMappingStatus.contains('SUBTOPIC_REVIEW_PENDING') ||
            item.topicLookupId.isEmpty ||
            item.questionNumber < 1 ||
            item.questionNumber > expectedMaxQuestionNumber ||
            excludedQuestionNumbers.contains(item.questionNumber) ||
            item.questionTextHindi.isEmpty ||
            (item.originalQuestionTextEnglish ?? '').trim().isEmpty ||
            item.optionsHindi.isNotEmpty ||
            item.optionsEnglish.isNotEmpty ||
            item.modelKeyOptionNumber != 0 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi != null ||
            item.pdfPage < 1 ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith(sourcePathPrefix) ||
            item.answerKeyStatus != 'FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING' ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw const FormatException(
        'SR-2 raw OCR candidates must be source-located, unique, locally grouped, '
        'option-unsegmented and final-key-reconciliation-pending.',
      );
    }
    return rows;
  }

  static Future<List<LocalPreviousPaperCandidate>> _readAyushSubjectReviewAsset(
    String assetPath, {
    required String sourceId,
    required String paperName,
    required int expectedCount,
    required Set<int> excludedQuestionNumbers,
    required String sourcePathPrefix,
  }) async {
    final decoded = jsonDecode(await rootBundle.loadString(assetPath));
    if (decoded is! Map<String, dynamic> ||
        decoded['items'] is! List ||
        decoded['candidate_count'] != expectedCount ||
        decoded['review_status'] != 'NEEDS_REVIEW' ||
        decoded['live_database_write'] != false ||
        decoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw FormatException('$sourceId Ayush review asset metadata is invalid.');
    }
    final rows = (decoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    final numbers = rows.map((item) => item.questionNumber).toSet();
    final expectedNumbers = Set<int>.from(
      List<int>.generate(110, (index) => index + 41),
    )..removeAll(excludedQuestionNumbers);
    if (rows.length != expectedCount ||
        rows.map((item) => item.candidateId).toSet().length != expectedCount ||
        numbers.length != expectedCount ||
        numbers.difference(expectedNumbers).isNotEmpty ||
        expectedNumbers.difference(numbers).isNotEmpty ||
        rows.any((item) =>
            !item.candidateId.startsWith('GK20DEC26-$sourceId-Q') ||
            item.conceptId.isNotEmpty ||
            !item.canonicalMappingStatus.contains('SUBTOPIC_REVIEW_PENDING') ||
            item.topicLookupId.isEmpty ||
            item.subject.isEmpty ||
            item.topic.isEmpty ||
            item.subtopic.isEmpty ||
            item.questionNumber < 41 ||
            item.questionNumber > 150 ||
            excludedQuestionNumbers.contains(item.questionNumber) ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) =>
                option.key.isEmpty || option.text.isEmpty) ||
            item.optionsEnglish.length != 4 ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi != null ||
            item.examName != 'RPSC Lecturer (Ayush Department) CBRT Examination 2025' ||
            item.paperName != paperName ||
            item.pdfPage < 1 ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith(sourcePathPrefix) ||
            !item.answerKeyStatus.contains('OFFICIAL_FINAL_ANSWER_KEY') ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw FormatException(
        '$sourceId Ayush candidates must be source-located, unique, four-option, '
        'official-final-key review rows with pending explanation and taxonomy.',
      );
    }
    return rows;
  }

  static Future<List<LocalPreviousPaperCandidate>> _readSeriesGkAsset(
    String assetPath, {
    required String sourceId,
    required String examName,
    required String sourcePathPrefix,
    int expectedCount = 40,
    int expectedMaxQuestionNumber = 40,
    String answerKeyStatus = 'RPSC_FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING_2026-10-28',
    Set<int> excludedQuestionNumbers = const <int>{},
    Set<int>? expectedQuestionNumbers,
  }) async {
    final decoded = jsonDecode(await rootBundle.loadString(assetPath));
    if (decoded is! Map<String, dynamic> ||
        decoded['items'] is! List ||
        decoded['candidate_count'] != expectedCount ||
        decoded['review_status'] != 'NEEDS_REVIEW' ||
        decoded['live_database_write'] != false ||
        decoded['previous_year_paper_lane'] !=
            'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM') {
      throw FormatException('$sourceId GK candidate asset review guard is invalid.');
    }
    final rows = (decoded['items'] as List)
        .whereType<Map>()
        .map((value) => LocalPreviousPaperCandidate.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
    final numbers = rows.map((item) => item.questionNumber).toSet();
    final expectedNumbers = expectedQuestionNumbers ??
        (Set<int>.from(List<int>.generate(expectedMaxQuestionNumber, (index) => index + 1))
          ..removeAll(excludedQuestionNumbers));
    final hasValidCandidateIds = rows.every((item) =>
        item.candidateId.startsWith('GK20DEC26-$sourceId-Q') ||
        (sourceId == 'SR-35' &&
            item.candidateId.startsWith('GK20DEC26-SR-35-IND-Q')));
    if (rows.length != expectedCount ||
        rows.map((item) => item.candidateId).toSet().length != expectedCount ||
        numbers.length != expectedCount ||
        numbers.difference(expectedNumbers).isNotEmpty ||
        expectedNumbers.difference(numbers).isNotEmpty ||
        !hasValidCandidateIds ||
        rows.any((item) =>
            item.questionNumber < 1 ||
            item.questionNumber > expectedMaxQuestionNumber ||
            item.examName != examName ||
            // A permanent concept is preferred. An explicitly pending
            // subtopic mapping may use its complete, stable local-only key.
            item.topicLookupId.isEmpty ||
            item.questionTextHindi.isEmpty ||
            item.optionsHindi.length != 4 ||
            item.optionsHindi.any((option) => option.key.isEmpty || option.text.isEmpty) ||
            item.modelKeyOptionNumber < 1 ||
            item.modelKeyOptionNumber > 4 ||
            item.answerInHindi.isEmpty ||
            item.explanationHindi == null ||
            item.explanationHindi!.isEmpty ||
            (item.pdfPage < 1 &&
                !item.sourceReference.contains('PDF पृष्ठ सत्यापन लंबित')) ||
            item.sourceReference.isEmpty ||
            !item.sourcePdfUrl.startsWith(sourcePathPrefix) ||
            item.answerKeyStatus != answerKeyStatus ||
            item.reviewStatus != 'NEEDS_REVIEW' ||
            item.previousYearPaperLane !=
                'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' ||
            item.liveDatabaseWrite)) {
      throw FormatException('$sourceId GK candidates must be unique Hindi four-option, source-located or explicitly page-pending, final-key sourced and review-only.');
    }
    return rows;
  }

}

String _readString(Object? value) => value is String ? value.trim() : '';

List<String> _readStringList(Object? value) => value is List
    ? value.whereType<String>().map((item) => item.trim()).where((item) => item.isNotEmpty).toList(growable: false)
    : const <String>[];

List<Map<String, dynamic>> _readMapList(Object? value) => value is List
    ? value.whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList(growable: false)
    : const <Map<String, dynamic>>[];

String? _optionalString(Object? value) {
  if (value is! String || value.trim().isEmpty) return null;
  return value.trim();
}

int _readInt(Object? value) => value is int ? value : int.tryParse('${value ?? ''}') ?? 0;
