import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../api/ai_comp_api_client.dart';
import '../localization/question_bank_labels.dart';
import '../models/preparation_models.dart';
import 'question_bank_screen.dart';

class OfflineStudyLibraryScreen extends StatefulWidget {
  const OfflineStudyLibraryScreen({
    super.key,
    this.dataLoader,
    this.onlineApi,
    this.onlineSubjects = const [],
  });

  final Future<OfflineStudyLibraryData> Function()? dataLoader;
  final AiCompApiClient? onlineApi;
  final List<QuestionBankSubject> onlineSubjects;

  static Future<OfflineStudyLibraryData> loadLibraryData() async {
    final catalogueSource = await rootBundle.loadString(
      'assets/question_bank/rajasthan_offline_catalogue.json',
    );
    final parallelDraftSource = await rootBundle.loadString(
      'assets/question_bank/rajasthan_parallel_subjects_drafts.json',
    );
    final historyDraftSource = await rootBundle.loadString(
      'assets/question_bank/rajasthan_history_chapter_2_drafts.json',
    );
    final historyParallelSource = await rootBundle.loadString(
      'assets/question_bank/rajasthan_history_parallel_drafts.json',
    );
    final rajasthanKoJanoPart1Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class9_part1_drafts.json',
    );
    final rajasthanKoJanoChapters2to8Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter1Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter1_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter2Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter2_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter2ParallelSource = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter2_parallel_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter3Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter3_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter4Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter4_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter5Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter5_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter6Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter6_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter7Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter7_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter9Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter9_drafts.json',
    );
    final rajasthanKoJanoClass10Part2Chapter10Source = await rootBundle.loadString(
      'assets/question_bank/rajasthan_ko_jano_class10_part2_chapter10_drafts.json',
    );

    final catalogueRaw = jsonDecode(catalogueSource);
    final parallelRaw = jsonDecode(parallelDraftSource);
    final historyRaw = jsonDecode(historyDraftSource);
    final historyParallelRaw = jsonDecode(historyParallelSource);
    final rajasthanKoJanoPart1Raw = jsonDecode(rajasthanKoJanoPart1Source);
    final rajasthanKoJanoChapters2to8Raw =
        jsonDecode(rajasthanKoJanoChapters2to8Source);
    final rajasthanKoJanoClass10Part2Chapter1Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter1Source);
    final rajasthanKoJanoClass10Part2Chapter2Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter2Source);
    final rajasthanKoJanoClass10Part2Chapter2ParallelRaw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter2ParallelSource);
    final rajasthanKoJanoClass10Part2Chapter3Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter3Source);
    final rajasthanKoJanoClass10Part2Chapter4Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter4Source);
    final rajasthanKoJanoClass10Part2Chapter5Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter5Source);
    final rajasthanKoJanoClass10Part2Chapter6Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter6Source);
    final rajasthanKoJanoClass10Part2Chapter7Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter7Source);
    final rajasthanKoJanoClass10Part2Chapter9Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter9Source);
    final rajasthanKoJanoClass10Part2Chapter10Raw =
        jsonDecode(rajasthanKoJanoClass10Part2Chapter10Source);
    if (catalogueRaw is! Map || catalogueRaw['subjects'] is! List ||
        parallelRaw is! Map || parallelRaw['items'] is! List ||
        historyRaw is! List || historyParallelRaw is! List ||
        rajasthanKoJanoPart1Raw is! Map ||
        rajasthanKoJanoPart1Raw['items'] is! List ||
        rajasthanKoJanoChapters2to8Raw is! Map ||
        rajasthanKoJanoChapters2to8Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter1Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter1Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter2Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter2Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter2ParallelRaw is! Map ||
        rajasthanKoJanoClass10Part2Chapter2ParallelRaw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter3Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter3Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter4Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter4Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter5Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter5Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter6Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter6Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter7Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter7Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter9Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter9Raw['items'] is! List ||
        rajasthanKoJanoClass10Part2Chapter10Raw is! Map ||
        rajasthanKoJanoClass10Part2Chapter10Raw['items'] is! List) {
      throw const FormatException('राजस्थान offline study data का प्रारूप सही नहीं है।');
    }

    final allCatalogueSubjects = (catalogueRaw['subjects'] as List)
        .whereType<Map>()
        .map((row) => Map<String, dynamic>.from(row))
        .toList(growable: false);
    // Keep the five core Rajasthan subjects and the additional Hindi,
    // English and journalism subjects from the offline catalogue. India GS
    // and Educational Psychology remain separate Previous Paper taxonomies.
    final subjects = allCatalogueSubjects
        .where((row) => !const <String>{
              'भारत सामान्य अध्ययन',
              'शैक्षिक मनोविज्ञान',
            }.contains(row['subject_label']))
        .toList(growable: false);
    // Keep every bundled Class X Part 2 chapter in the same offline dataset so topic/subtopic filtering sees its questions.
    final questions = <Map<String, dynamic>>[
      ...historyRaw
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...historyParallelRaw
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(parallelRaw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoPart1Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoChapters2to8Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter1Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter2Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter2ParallelRaw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter3Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter4Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter5Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter6Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter7Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter9Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
      ...(rajasthanKoJanoClass10Part2Chapter10Raw['items'] as List)
          .whereType<Map>()
          .map((row) => Map<String, dynamic>.from(row)),
    ];

    final catalogueConceptIds = allCatalogueSubjects
        .expand((subject) => (subject['topic_groups'] as List))
        .expand((group) => (group as Map)['subtopics'] as List)
        .map((subtopic) => (subtopic as Map)['concept_id'] as String)
        .toSet();
    final subjectLabels = subjects
        .map((subject) => (subject['subject_label'] as String? ?? '').trim())
        .toSet();
    const requiredRajasthanSubjects = <String>{
      'राजस्थान इतिहास',
      'राजस्थान भूगोल',
      'राजस्थान राजव्यवस्था एवं प्रशासन',
      'राजस्थान कला एवं संस्कृति',
      'राजस्थान अर्थव्यवस्था',
    };
    final hasInvalidSubject = subjects.any((subject) {
      final label = (subject['subject_label'] as String? ?? '').trim();
      final topicGroups = subject['topic_groups'];
      return label.isEmpty ||
          topicGroups is! List ||
          topicGroups.isEmpty ||
          topicGroups.any((group) {
            if (group is! Map) return true;
            final subtopics = group['subtopics'];
            return subtopics is! List ||
                subtopics.isEmpty ||
                subtopics.any((subtopic) =>
                    subtopic is! Map ||
                    (subtopic['concept_id'] as String? ?? '').trim().isEmpty);
          });
    });
    final questionIds = <String>{};
    final normalisedQuestionStems = <String>{};
    // Subject count is catalogue-driven: newer Hindi/English and other
    // offline subjects must not invalidate an otherwise healthy bundle.
    if (!subjectLabels.containsAll(requiredRajasthanSubjects) ||
        subjectLabels.length != subjects.length ||
        hasInvalidSubject ||
        questions.isEmpty ||
        questions.length > 10000) {
      throw FormatException(
        'राजस्थान library integrity check failed: '
        '${subjects.length} विषय, ${questions.length} प्रश्न मिले।',
      );
    }
    if (questions.any((item) {
      final id = item['one_liner_id'] as String? ?? '';
      final conceptId = item['concept_id'] as String? ?? '';
      final question = (item['question_text'] as String? ?? '').trim();
      final url = Uri.tryParse(item['source_url'] as String? ?? '');
      final stem = question.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
      return item['language_code'] != 'hi' ||
          item['verification_status'] != 'NEEDS_REVIEW' ||
          id.isEmpty ||
          conceptId.isEmpty ||
          !catalogueConceptIds.contains(conceptId) ||
          question.isEmpty ||
          url == null ||
          url.scheme != 'https' ||
          url.host.isEmpty ||
          (item['source_evidence'] as String? ?? '').trim().isEmpty ||
          !questionIds.add(id) ||
          !normalisedQuestionStems.add(stem);
    })) {
      throw const FormatException(
        'Offline library में हिंदी, स्रोत-साक्ष्य या review status की जाँच विफल हुई।',
      );
    }
    return OfflineStudyLibraryData(subjects: subjects, questions: questions);
  }

  @override
  State<OfflineStudyLibraryScreen> createState() =>
      _OfflineStudyLibraryScreenState();
}

class _OfflineStudyLibraryScreenState extends State<OfflineStudyLibraryScreen> {
  late final Future<OfflineStudyLibraryData> _libraryFuture;

  @override
  void initState() {
    super.initState();
    _libraryFuture =
        widget.dataLoader?.call() ?? OfflineStudyLibraryScreen.loadLibraryData();
  }

  static IconData _subjectIcon(String label) {
    if (label.contains('इतिहास')) return Icons.history_edu_rounded;
    if (label.contains('भूगोल')) return Icons.public_rounded;
    if (label.contains('राजव्यवस्था')) return Icons.account_balance_rounded;
    if (label.contains('कला')) return Icons.palette_rounded;
    if (label.contains('अर्थव्यवस्था')) return Icons.currency_rupee_rounded;
    return Icons.menu_book_rounded;
  }

  static Color _subjectAccent(String label) {
    if (label.contains('इतिहास')) return const Color(0xFF9A5B28);
    if (label.contains('भूगोल')) return const Color(0xFF187B62);
    if (label.contains('राजव्यवस्था')) return const Color(0xFF3155A5);
    if (label.contains('कला')) return const Color(0xFF8B4AA8);
    if (label.contains('अर्थव्यवस्था')) return const Color(0xFF087F8C);
    return const Color(0xFF4338CA);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      appBar: AppBar(
        title: const Text(
          'राजस्थान अध्ययन लाइब्रेरी',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: const Color(0xFFF5F7FC),
        surfaceTintColor: Colors.transparent,
      ),
      body: FutureBuilder<OfflineStudyLibraryData>(
        future: _libraryFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.menu_book_outlined, size: 42),
                    const SizedBox(height: 12),
                    const Text(
                      'अध्ययन सामग्री लोड नहीं हो सकी',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Offline content bundle की जाँच आवश्यक है।${snapshot.error ?? ''}',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }
          final library = snapshot.data!;
          final offlineSubjectLabels = library.subjects
              .map((item) => questionBankHindiLabel(item['subject_label'] as String))
              .toSet();
          final onlineOnlySubjects = widget.onlineSubjects
              .where((item) => !offlineSubjectLabels.contains(
                    questionBankHindiLabel(item.subjectLabel),
                  ))
              .toList(growable: false);
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF172554), Color(0xFF3730A3), Color(0xFF6D28D9)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'RAJASTHAN STUDY SPACE',
                      style: TextStyle(
                        color: Color(0xFFE0E7FF),
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'विषय से प्रश्न तक\nबिना इंटरनेट पढ़ाई',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _LibraryMetric(
                          value: '${library.subjects.length}',
                          label: 'ऑफलाइन विषय',
                        ),
                        const SizedBox(width: 20),
                        _LibraryMetric(
                          value: '${library.topicGroupCount}',
                          label: 'मुख्य विषय',
                        ),
                        const SizedBox(width: 20),
                        _LibraryMetric(
                          value: '${library.conceptCount}',
                          label: 'उप-विषय',
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'डाउनलोड किए हुए राजस्थान अध्ययन नोट्स बिना इंटरनेट पढ़ें। बाकी उपलब्ध विषय इसी सूची में इंटरनेट के माध्यम से खुलेंगे।',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.88),
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'सभी उपलब्ध विषय',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                '${library.subjects.length} ऑफलाइन विषय • ${onlineOnlySubjects.length} इंटरनेट से खुलने वाले विषय',
                style: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: library.subjects.length + onlineOnlySubjects.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.25,
                ),
                itemBuilder: (context, index) {
                  if (index >= library.subjects.length) {
                    final subject = onlineOnlySubjects[index - library.subjects.length];
                    final subjectLabel = questionBankHindiLabel(subject.subjectLabel);
                    final accent = _subjectAccent(subjectLabel);
                    return Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          final api = widget.onlineApi;
                          if (api == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('इस विषय को खोलने के लिए इंटरनेट/API कनेक्शन चाहिए।'),
                              ),
                            );
                            return;
                          }
                          Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (_) => QuestionBankScreen(
                                api: api,
                                subjectId: subject.subjectId,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 46,
                                    height: 46,
                                    decoration: BoxDecoration(
                                      color: accent.withValues(alpha: 0.10),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Icon(_subjectIcon(subjectLabel), color: accent, size: 25),
                                  ),
                                  const Spacer(),
                                  const Icon(Icons.cloud_outlined, color: Color(0xFF64748B)),
                                ],
                              ),
                              Text(
                                subjectLabel,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                              ),
                              Text(
                                '${subject.conceptCount} विषय • इंटरनेट चाहिए',
                                style: const TextStyle(color: Color(0xFF64748B), fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                  final subject = library.subjects[index];
                  final subjectLabel = subject['subject_label'] as String;
                  final accent = _subjectAccent(subjectLabel);
                  final concepts = _subtopics(subject);
                  return Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => Navigator.of(context).push<void>(
                        MaterialPageRoute(
                          builder: (_) => _OfflineSubjectScreen(
                            subject: subject,
                            library: library,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                _subjectIcon(subjectLabel),
                                color: accent,
                                size: 25,
                              ),
                            ),
                            Text(
                              subject['subject_label'] as String,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '${concepts.length} उप-विषय • डाउनलोड उपलब्ध',
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              const Text(
                'ऑफलाइन प्रश्नोत्तर अध्ययन नोट्स हैं। Previous Exam section में केवल आधिकारिक स्रोत और सत्यापित उत्तर-कुंजी से जुड़े पुराने प्रश्न दिखेंगे।',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 12, height: 1.4),
              ),
            ],
          );
        },
      ),
    );
  }

  static List<Map<String, dynamic>> _subtopics(Map<String, dynamic> subject) {
    final result = <Map<String, dynamic>>[];
    final groups = subject['topic_groups'];
    if (groups is! List) return result;
    for (final rawGroup in groups.whereType<Map>()) {
      final subtopics = rawGroup['subtopics'];
      if (subtopics is List) {
        result.addAll(
          subtopics.whereType<Map>().map((row) => Map<String, dynamic>.from(row)),
        );
      }
    }
    return result;
  }
}

class OfflineStudyLibraryData {
  const OfflineStudyLibraryData({required this.subjects, required this.questions});

  final List<Map<String, dynamic>> subjects;
  final List<Map<String, dynamic>> questions;

  int get topicGroupCount => subjects.fold<int>(
        0,
        (sum, subject) => sum + ((subject['topic_groups'] as List?)?.length ?? 0),
      );

  int get conceptCount => subjects.fold<int>(
        0,
        (sum, subject) {
          final groups = subject['topic_groups'];
          if (groups is! List) return sum;
          return sum + groups.whereType<Map>().fold<int>(
            0,
            (groupSum, group) {
              final subs = group['subtopics'];
              return groupSum + (subs is List ? subs.length : 0);
            },
          );
        },
      );

  List<Map<String, dynamic>> itemsForConcept(String conceptId) {
    return questions.where((item) {
      if (item['concept_id'] == conceptId) return true;
      final related = item['related_concept_ids'];
      return related is List && related.contains(conceptId);
    }).toList(growable: false)
      ..sort((a, b) => (a['one_liner_id'] as String)
          .compareTo(b['one_liner_id'] as String));
  }
}

class _LibraryMetric extends StatelessWidget {
  const _LibraryMetric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Color(0xFFDDD6FE), fontSize: 11),
        ),
      ],
    );
  }
}

class _OfflineSubjectScreen extends StatelessWidget {
  const _OfflineSubjectScreen({
    required this.subject,
    required this.library,
  });

  final Map<String, dynamic> subject;
  final OfflineStudyLibraryData library;

  @override
  Widget build(BuildContext context) {
    final groups = (subject['topic_groups'] as List? ?? const [])
        .whereType<Map>()
        .map((row) => Map<String, dynamic>.from(row))
        .toList(growable: false);
    final conceptTotal = groups.fold<int>(
      0,
      (sum, group) => sum + ((group['subtopics'] as List?)?.length ?? 0),
    );
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      appBar: AppBar(
        title: Text(subject['subject_label'] as String),
        backgroundColor: const Color(0xFFF5F7FC),
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '$conceptTotal उप-विषय • पूरा मुख्य विषयवार क्रम',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF64748B),
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 12),
          for (final group in groups)
            Builder(builder: (context) {
              final subtopics = (group['subtopics'] as List? ?? const [])
                  .whereType<Map>()
                  .map((row) => Map<String, dynamic>.from(row))
                  .toList(growable: false);
              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                child: ExpansionTile(
                  initiallyExpanded: groups.length == 1,
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFEEF2FF),
                    child: Icon(Icons.account_tree_outlined, color: Color(0xFF4338CA)),
                  ),
                  title: Text(
                    group['topic_name'] as String,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text('${subtopics.length} उप-विषय'),
                  children: [
                    for (final concept in subtopics)
                      Builder(builder: (context) {
                        final conceptId = concept['concept_id'] as String;
                        return ListTile(
                          title: Text(concept['label'] as String),
                          subtitle: const Text(
                            'अध्ययन प्रश्नोत्तर खोलें',
                            style: TextStyle(fontSize: 12),
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (_) => _OfflineTopicScreen(
                                concept: concept,
                                topicName: group['topic_name'] as String,
                                subjectName: subject['subject_label'] as String,
                                items: library.itemsForConcept(conceptId),
                              ),
                            ),
                          ),
                        );
                      }),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _OfflineTopicScreen extends StatelessWidget {
  const _OfflineTopicScreen({
    required this.concept,
    required this.topicName,
    required this.subjectName,
    required this.items,
  });

  final Map<String, dynamic> concept;
  final String topicName;
  final String subjectName;
  final List<Map<String, dynamic>> items;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      appBar: AppBar(
        title: Text(concept['label'] as String),
        backgroundColor: const Color(0xFFF5F7FC),
        surfaceTintColor: Colors.transparent,
      ),
      body: items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.edit_note_rounded, size: 48, color: Color(0xFF64748B)),
                    const SizedBox(height: 12),
                    const Text(
                      'इस उप-विषय के प्रश्न तैयारी में हैं',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$subjectName → $topicName → ${concept['label']}\n'
                      'यह उप-विषय master roadmap में मौजूद है। स्रोत-जाँच के बाद प्रश्न जोड़े जाएँगे।',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Color(0xFF64748B), height: 1.5),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  '$subjectName → $topicName → ${concept['label']}',
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'अध्ययन प्रश्नोत्तर',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  'ये अध्ययन नोट्स हैं; इन्हें स्वतंत्र रूप से सत्यापित परीक्षा-प्रश्न या आधिकारिक Previous Exam प्रश्नपत्र न समझें।',
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
                ),
                const SizedBox(height: 12),
                for (var index = 0; index < items.length; index++)
                  _DraftQuestionCard(index: index + 1, item: items[index]),
              ],
            ),
    );
  }
}

class _DraftQuestionCard extends StatelessWidget {
  const _DraftQuestionCard({required this.index, required this.item});

  final int index;
  final Map<String, dynamic> item;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7ED),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'अध्ययन नोट्स',
                style: TextStyle(
                  color: Color(0xFF9A3412),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'प्रश्न $index. ${item['question_text']}',
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, height: 1.35),
            ),
            const SizedBox(height: 9),
            Text(
              'उत्तर: ${item['answer_text']}',
              style: const TextStyle(fontSize: 14, height: 1.45),
            ),
            const SizedBox(height: 10),
            Text(
              'स्रोत-संदर्भ: ${item['source_evidence']}',
              style: const TextStyle(color: Color(0xFF64748B), fontSize: 11, height: 1.4),
            ),
            const SizedBox(height: 5),
            SelectableText(
              'स्रोत: ${item['source_url']}',
              style: const TextStyle(color: Color(0xFF475569), fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
