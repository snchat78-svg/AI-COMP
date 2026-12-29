import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/preparation_models.dart';
import '../localization/question_bank_labels.dart';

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
  static const int totalCount = 3036;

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

  /// Returns catalogue topics that actually have bundled Hindi study notes.
  ///
  /// This keeps the subject → topic → subtopic route usable when the online
  /// topic endpoint is unavailable or has not yet been populated.
  static Future<List<QuestionBankTopic>> loadTopicsForSubject(
    String subjectId,
  ) async {
    final decoded = jsonDecode(await rootBundle.loadString(
      'assets/question_bank/rajasthan_offline_catalogue.json',
    ));
    if (decoded is! Map<String, dynamic> || decoded['subjects'] is! List) {
      throw const FormatException(
        'Offline question-bank catalogue has an invalid structure.',
      );
    }

    final selectedLabel =
        questionBankHindiLabel(subjectId).trim().toLowerCase();
    final subjects = (decoded['subjects'] as List)
        .whereType<Map>()
        .map((value) => Map<String, dynamic>.from(value))
        .where((subject) {
          final id = (subject['subject_id'] as String? ?? '').trim();
          final label = (subject['subject_label'] as String? ?? '').trim();
          return questionBankHindiLabel(id).trim().toLowerCase() ==
                  selectedLabel ||
              questionBankHindiLabel(label).trim().toLowerCase() ==
                  selectedLabel;
        })
        .toList(growable: false);
    if (subjects.isEmpty) return const <QuestionBankTopic>[];

    final items = await loadAll();
    final countsByConcept = <String, int>{};
    for (final item in items) {
      countsByConcept.update(
        item.conceptId,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }

    final topicsById = <String, QuestionBankTopic>{};
    for (final subject in subjects) {
      final subjectLabel =
          (subject['subject_label'] as String? ?? '').trim();
      final groups = subject['topic_groups'];
      if (groups is! List) continue;
      for (final rawGroup in groups.whereType<Map>()) {
        final group = Map<String, dynamic>.from(rawGroup);
        final topicName = (group['topic_name'] as String? ?? '').trim();
        final rawSubtopics = group['subtopics'];
        if (rawSubtopics is! List) continue;
        for (final rawSubtopic in rawSubtopics.whereType<Map>()) {
          final subtopic = Map<String, dynamic>.from(rawSubtopic);
          final conceptId =
              (subtopic['concept_id'] as String? ?? '').trim();
          final label = (subtopic['label'] as String? ?? '').trim();
          final count = countsByConcept[conceptId] ?? 0;
          if (conceptId.isEmpty || label.isEmpty || count == 0) continue;
          topicsById.putIfAbsent(
            conceptId,
            () => QuestionBankTopic(
              conceptId: conceptId,
              label: label,
              subject: subjectLabel,
              topic: topicName.isEmpty ? null : topicName,
              subtopic: label,
              verifiedOneLinerCount: 0,
              pendingOneLinerCount: count,
            ),
          );
        }
      }
    }

    final topics = topicsById.values.toList(growable: false);
    topics.sort((a, b) {
      final topicCompare = (a.topic ?? '').toLowerCase().compareTo(
            (b.topic ?? '').toLowerCase(),
          );
      if (topicCompare != 0) return topicCompare;
      return (a.subtopic ?? a.label).toLowerCase().compareTo(
            (b.subtopic ?? b.label).toLowerCase(),
          );
    });
    return topics;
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
