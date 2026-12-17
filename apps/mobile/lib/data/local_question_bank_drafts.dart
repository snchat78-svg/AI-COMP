import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/preparation_models.dart';

/// Local, source-attributed Hindi study-note drafts bundled for offline reading.
///
/// All records are still NEEDS_REVIEW. This loader never promotes a draft to
/// VERIFIED and these records are not eligible for Previous Exam or quiz use.
class LocalQuestionBankDrafts {
  LocalQuestionBankDrafts._();

  static const String _chapterTwoAsset =
      'assets/question_bank/rajasthan_history_chapter_2_drafts.json';
  static const String _historyParallelAsset =
      'assets/question_bank/rajasthan_history_parallel_drafts.json';
  static const String _parallelSubjectsAsset =
      'assets/question_bank/rajasthan_parallel_subjects_drafts.json';
  static const String _rajasthanAdhyayanPart1Asset =
      'assets/question_bank/rajasthan_adhyayan_class9_part1_drafts.json';
  static const String _rajasthanKoJanoClass9Part1Asset =
      'assets/question_bank/rajasthan_ko_jano_class9_part1_drafts.json';
  static const String _rajasthanKoJanoChapters2to8Asset =
      'assets/question_bank/rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter1Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter1_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter2Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter2_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter2ParallelAsset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter2_parallel_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter3Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter3_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter4Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter4_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter5Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter5_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter6Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter6_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter7Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter7_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter9Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter9_drafts.json';
  static const String _rajasthanKoJanoClass10Part2Chapter10Asset =
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter10_drafts.json';

  static const Map<String, int> _chapterTwoCountsByConcept = {
    'catalog.rajasthan_history_ancient_history_kalibangan': 312,
    'catalog.rajasthan_history_ancient_history_ahar_banas_culture': 58,
    'catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura_culture': 18,
    'catalog.rajasthan_history_ancient_history_bairat': 12,
    'catalog.rajasthan_history_ancient_history_matsya_janapada': 10,
    'catalog.rajasthan_history_ancient_history_stone_age_sites_bagor_tilwara': 4,
  };

  /// Total bundled draft rows across all sixteen offline Rajasthan assets.
  // Includes Class IX supplements and 1,023 Class X Part 2 Chapter 1–7 and 9–10 rows.
  static const int totalCount = 3031;

  static Future<List<TopicOneLinerItem>>? _cachedAll;

  /// Direct count for the original Chapter 2 site groups.
  ///
  /// Use [loadForConcept] for the complete local rows of any concept.
  static int countForConcept(String conceptId) =>
      _chapterTwoCountsByConcept[conceptId] ?? 0;

  @visibleForTesting
  static void primeForTests(List<TopicOneLinerItem> items) {
    _cachedAll = Future.value(List.unmodifiable(items));
  }

  @visibleForTesting
  static void resetForTests() {
    _cachedAll = null;
  }

  static Future<List<TopicOneLinerItem>> loadAll() {
    return _cachedAll ??= _readAssets();
  }

  static Future<List<TopicOneLinerItem>> loadForConcept(
    String conceptId,
  ) async {
    final items = await loadAll();
    return items
        .where((item) => item.conceptId == conceptId)
        .toList(growable: false);
  }

  static Future<List<TopicOneLinerItem>> _readListAsset(String assetPath) async {
    final decoded = jsonDecode(await rootBundle.loadString(assetPath));
    final rows = decoded is List
        ? decoded
        : decoded is Map<String, dynamic>
            ? decoded['items']
            : null;
    if (rows is! List) {
      throw FormatException(
        'Local question-bank asset must contain a list: $assetPath',
      );
    }
    return rows
        .whereType<Map>()
        .map((value) => TopicOneLinerItem.fromJson(
              Map<String, dynamic>.from(value),
            ))
        .toList(growable: false);
  }

  static Future<List<TopicOneLinerItem>> _readAssets() async {
    final batches = await Future.wait([
      _readListAsset(_chapterTwoAsset),
      _readListAsset(_historyParallelAsset),
      _readListAsset(_parallelSubjectsAsset),
      _readListAsset(_rajasthanAdhyayanPart1Asset),
      _readListAsset(_rajasthanKoJanoClass9Part1Asset),
      _readListAsset(_rajasthanKoJanoChapters2to8Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter1Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter2Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter2ParallelAsset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter3Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter4Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter5Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter6Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter7Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter9Asset),
      _readListAsset(_rajasthanKoJanoClass10Part2Chapter10Asset),
    ]);
    final items = batches.expand((batch) => batch).toList(growable: false);

    if (items.length != totalCount) {
      throw FormatException(
        'Offline question-bank assets expected $totalCount rows but found ${items.length}.',
      );
    }

    final ids = items.map((item) => item.oneLinerId).toSet();
    if (ids.length != items.length ||
        items.any((item) => item.oneLinerId.trim().isEmpty)) {
      throw const FormatException(
        'Offline question-bank asset IDs must be non-empty and globally unique.',
      );
    }

    if (items.any((item) =>
        item.verificationStatus != 'NEEDS_REVIEW' ||
        item.languageCode != 'hi' ||
        item.conceptId.trim().isEmpty ||
        item.questionText.trim().isEmpty ||
        item.answerText.trim().isEmpty ||
        item.sourceEvidence.trim().isEmpty ||
        item.sourceUrl?.startsWith('https://') != true)) {
      throw const FormatException(
        'Offline study-note drafts must be complete Hindi HTTPS-source records and remain NEEDS_REVIEW.',
      );
    }

    return List.unmodifiable(items);
  }
}
