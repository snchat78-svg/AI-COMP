import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';



import 'package:ai_comp_mobile/data/local_question_bank_drafts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled offline Hindi drafts include all sixteen assets and the original five Chapter 2 site concepts', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    expect(items.length, 3036);
    expect(LocalQuestionBankDrafts.totalCount, 3036);
    final rbseHistoryCulture = items
        .where((item) => item.oneLinerId.startsWith('RBSE-HC-'))
        .toList(growable: false);
    expect(rbseHistoryCulture.length, 140);
    expect(rbseHistoryCulture.map((item) => item.oneLinerId).toSet().length, 140);
    expect(rbseHistoryCulture.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(rbseHistoryCulture.every((item) => item.languageCode == 'hi'), isTrue);
    expect(rbseHistoryCulture.every((item) => item.sourceUrl?.contains('HistorynCulture.pdf') ?? false), isTrue);
    expect(rbseHistoryCulture.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);


    final expected = <String, int>{
      'catalog.rajasthan_history_ancient_history_kalibangan': 319,
      'catalog.rajasthan_history_ancient_history_ahar_banas_culture': 67,
      'catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura_culture': 22,
      'catalog.rajasthan_history_ancient_history_bairat': 18,
      'catalog.rajasthan_history_ancient_history_matsya_janapada': 13,
    };
    for (final entry in expected.entries) {
      final childItems =
          await LocalQuestionBankDrafts.loadForConcept(entry.key);
      expect(childItems.length, entry.value, reason: entry.key);
      expect(childItems.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
      expect(childItems.every((item) => item.languageCode == 'hi'), isTrue);
      expect(childItems.every((item) => item.sourceEvidence.isNotEmpty), isTrue);
    }

    final traditionalDressItems = await LocalQuestionBankDrafts.loadForConcept(
      'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_traditional_dress_and_ornaments',
    );
    expect(traditionalDressItems.length, 72);
    expect(
      traditionalDressItems.singleWhere((item) => item.oneLinerId == 'RAC-DRESS-001').questionText,
      'राजस्थान की पारंपरिक वेशभूषा को मुख्य रूप से कौन-से कारक प्रभावित करते हैं?',
    );
    final guhilItems = await LocalQuestionBankDrafts.loadForConcept(
      'catalog.rajasthan_history_major_dynasties_guhila_and_sisodia',
    );
    expect(guhilItems.length, 17);
    for (var number = 3; number <= 12; number++) {
      final id = 'HIS-GUH-${number.toString().padLeft(3, '0')}';
      final item = guhilItems.singleWhere((candidate) => candidate.oneLinerId == id);
      expect(item.languageCode, 'hi');
      expect(item.verificationStatus, 'NEEDS_REVIEW');
      expect(item.sourceUrl, startsWith('https://egyankosh.ac.in/'));
      expect(item.sourceEvidence, contains('printed p'));
    }

    final bhatiItems = await LocalQuestionBankDrafts.loadForConcept(
      'catalog.rajasthan_history_major_dynasties_bhati',
    );
    expect(bhatiItems.any((item) => item.oneLinerId == 'HIS-BHA-001'), isTrue);

    final bairatItems = await LocalQuestionBankDrafts.loadForConcept(
      'catalog.rajasthan_history_ancient_history_bairat',
    );
    final coinHoard = bairatItems.singleWhere(
      (item) => item.oneLinerId == 'ch2_BRT-012',
    );
    expect(coinHoard.questionText, 'बैराठ के ऊपरी मंच पर स्थित मठ में मिले चाँदी के सिक्कों के भंडार में कुल कितने सिक्के थे?');
    expect(coinHoard.answerText, 'कुल 36 सिक्के—8 पंच-चिह्नित और 28 यूनानी व हिंद-यूनानी सिक्के।');
    expect(coinHoard.verificationStatus, 'NEEDS_REVIEW');
    expect(coinHoard.sourceUrl?.startsWith('https://'), isTrue);
    expect(coinHoard.sourceEvidence.contains('printed p. 21'), isTrue);
  });

  test('offline topic list exposes only catalogue subtopics with bundled question counts', () async {
    final topics = await LocalQuestionBankDrafts.loadTopicsForSubject('Rajasthan History');
    final kalibanga = topics.singleWhere(
      (topic) => topic.conceptId ==
          'catalog.rajasthan_history_ancient_history_kalibangan',
    );
    expect(kalibanga.subject, 'राजस्थान इतिहास');
    expect(kalibanga.topic, 'राजस्थान के प्राचीन सभ्यता स्थल');
    expect(kalibanga.subtopic, 'कालीबंगा');
    expect(kalibanga.verifiedOneLinerCount, 0);
    expect(kalibanga.pendingOneLinerCount, 319);
    expect(topics.every((topic) => topic.pendingOneLinerCount > 0), isTrue);
    expect(
      await LocalQuestionBankDrafts.loadTopicsForSubject('Indian History'),
      isEmpty,
    );
  });

  test('RBSE Class X Part 2 Chapter 1 drafts retain page locators and correct topic mappings', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final classTen = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 1 && number <= 33;
    }).toList(growable: false);
    expect(classTen.length, 33);
    expect(classTen.map((item) => item.oneLinerId).toSet().length, 33);
    expect(classTen.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(classTen.every((item) => item.languageCode == 'hi'), isTrue);
    expect(classTen.every((item) => item.sourceEvidence.contains('PDF पृ.')), isTrue);
    expect(classTen.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    expect(classTen.every((item) => item.sourceUrl == 'https://rajeduboard.rajasthan.gov.in/books/left.htm'), isTrue);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_historical_regions_historical_regional_names')).length, 2);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_geography_rivers_and_drainage_river_basin_classification')).length, 8);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_economy_trade_and_commerce_merchant_families')).length, 3);
  });

  test('RBSE Class X Part 2 Chapter 2 drafts are page-located and concept-mapped', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final chapterTwo = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 34 && number <= 46;
    }).toList(growable: false);
    expect(chapterTwo.length, 13);
    expect(chapterTwo.map((item) => item.oneLinerId).toSet().length, 13);
    expect(chapterTwo.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(chapterTwo.every((item) => item.languageCode == 'hi'), isTrue);
    expect(chapterTwo.every((item) => item.sourceEvidence.contains('PDF पृ.')), isTrue);
    expect(chapterTwo.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    expect(chapterTwo.every((item) => item.sourceEvidence.contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_ancient_history_stone_age_sites_bagor_tilwara')).length, 4);
    expect(LocalQuestionBankDrafts.countForConcept('catalog.rajasthan_history_ancient_history_stone_age_sites_bagor_tilwara'), 4);
    expect(chapterTwo.where((item) => item.conceptId == 'catalog.rajasthan_history_ancient_history_kalibangan').length, 1);
    expect(chapterTwo.where((item) => item.conceptId == 'catalog.rajasthan_history_ancient_history_ahar_banas_culture').length, 5);
    expect(chapterTwo.where((item) => item.conceptId == 'catalog.rajasthan_history_ancient_history_bairat').length, 3);
  });


  test('RBSE Class X Part 2 Chapter 3 drafts are source-located, unique and mapped to canonical topics', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final chapterThree = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 60 && number <= 149;
    }).toList(growable: false);
    expect(chapterThree.length, 90);
    expect(chapterThree.map((item) => item.oneLinerId).toSet().length, 90);
    expect(chapterThree.every((item) => item.languageCode == 'hi'), isTrue);
    expect(chapterThree.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(chapterThree.every((item) => item.sourceUrl?.contains('Rajasthanpart2_') ?? false), isTrue);
    expect(chapterThree.every((item) => item.sourceEvidence.contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(chapterThree.every((item) => item.sourceEvidence.contains('PDF पृ.')), isTrue);
    expect(chapterThree.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    expect(chapterThree.every((item) => ((item.questionText.endsWith('?') || item.questionText.endsWith('।')) || item.questionText.endsWith('।'))), isTrue);
    expect(chapterThree.every((item) => !item.questionText.contains('किस इतिहासकार') &&
        !item.questionText.contains('किस लेखक') &&
        !item.questionText.contains('किस स्रोत के अनुसार')), isTrue);
    final expectedChapterThreeConceptCounts = <String, int>{
      'catalog.rajasthan_history_medieval_rajasthan_early_muslim_invasions_and_resistance': 2,
      'catalog.rajasthan_history_major_dynasties_gurjara_pratihara': 4,
      'catalog.rajasthan_history_major_dynasties_chauhan': 14,
      'catalog.rajasthan_history_battles_and_treaties_battle_of_kasindra': 2,
      'catalog.rajasthan_history_battles_and_treaties_battles_of_tarain': 4,
      'catalog.rajasthan_history_battles_and_treaties_battle_of_bhutala': 1,
      'catalog.rajasthan_history_battles_and_treaties_battle_of_sarangpur': 1,
      'catalog.rajasthan_history_battles_and_treaties_battle_of_giri_sumel': 2,
      'catalog.rajasthan_history_medieval_rajasthan_mewar': 44,
      'catalog.rajasthan_history_medieval_rajasthan_marwar': 8,
    };
    for (final entry in expectedChapterThreeConceptCounts.entries) {
      expect(chapterThree.where((item) => item.conceptId == entry.key).length,
          entry.value, reason: entry.key);
    }
  });


  test('RBSE Class X Part 2 Chapter 4 drafts are source-located and mapped to canonical topics', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final chapterFour = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 150 && number <= 260;
    }).toList(growable: false);
    expect(chapterFour.length, 111);
    expect(chapterFour.map((item) => item.oneLinerId).toSet().length, 111);
    expect(chapterFour.every((item) => item.languageCode == 'hi'), isTrue);
    expect(chapterFour.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(chapterFour.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    expect(chapterFour.every((item) => item.sourceEvidence.contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_princely_states_jhalawar')).length, 2);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_princely_states_bharatpur')).length, 3);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_social_reform_sati_abolition')).length, 5);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_modern_education_education_in_princely_states')).length, 12);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_princely_welfare_public_welfare_measures')).length, 14);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_princely_cultural_heritage_architecture_and_observatories')).length, 5);
    expect((await LocalQuestionBankDrafts.loadForConcept('catalog.rajasthan_history_princely_cultural_heritage_literature_and_libraries')).length, 7);
  });


  test('RBSE Class X Part 2 Chapter 5 drafts are source-located, unique and mapped to the offline catalogue', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final chapterFive = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 261 && number <= 366;
    }).toList(growable: false);
    expect(chapterFive.length, 106);
    expect(chapterFive.map((item) => item.oneLinerId).toSet().length, 106);
    expect(chapterFive.every((item) => item.languageCode == 'hi'), isTrue);
    expect(chapterFive.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(chapterFive.every((item) => item.sourceUrl?.contains('Rajasthanpart2_') ?? false), isTrue);
    expect(chapterFive.every((item) => item.sourceEvidence.contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(chapterFive.every((item) => item.sourceEvidence.contains('PDF पृ.')), isTrue);
    expect(chapterFive.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    expect(chapterFive.every((item) => (item.questionText.endsWith('?') || item.questionText.endsWith('।'))), isTrue);
    for (final conceptId in <String>[
      'catalog.rajasthan_art_and_culture_social_life_suriiti_and_positive_customs',
      'catalog.rajasthan_geography_climate_and_environment_oran_gauchar_biodiversity_conservation',
      'catalog.rajasthan_art_and_culture_social_life_hospitality_and_welcome',
      'catalog.rajasthan_art_and_culture_social_life_women_respect_and_safety',
      'catalog.rajasthan_art_and_culture_social_life_vow_and_aan_tradition',
      'catalog.rajasthan_art_and_culture_religion_and_philosophy_doli_land',
      'catalog.rajasthan_history_historical_sources_genealogy_writing',
      'catalog.rajasthan_economy_trade_and_commerce_hundi_credit',
      'catalog.rajasthan_art_and_culture_social_life_dharam_bhai_and_social_harmony',
      'catalog.rajasthan_art_and_culture_social_life_lavan_lah_community_cooperation'
    ]) {
      expect(chapterFive.any((item) => item.conceptId == conceptId), isTrue, reason: conceptId);
    }
  });

  test('RBSE Class X Part 2 Chapter 9 drafts cover economy, irrigation and governance concepts', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final chapterNine = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 677 && number <= 877;
    }).toList(growable: false);
    expect(chapterNine.length, 201);
    expect(chapterNine.map((item) => item.oneLinerId).toSet().length, 201);
    expect(chapterNine.first.oneLinerId, 'RKJ10P2-677');
    expect(chapterNine.last.oneLinerId, 'RKJ10P2-877');
    expect(chapterNine.every((item) => item.sourceEvidence.contains('अध्याय 9')), isTrue);
    expect(chapterNine.every((item) => item.languageCode == 'hi'), isTrue);
    expect(chapterNine.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(chapterNine.every((item) => item.sourceUrl?.contains('Rajasthanpart2_') ?? false), isTrue);
    expect(chapterNine.every((item) => item.sourceEvidence.contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(chapterNine.every((item) => item.sourceEvidence.contains('PDF पृ.')), isTrue);
    expect(chapterNine.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    final chapterNineConcepts = <String>[
      'catalog.rajasthan_economy_agriculture_and_livestock_land_classification_and_revenue',
      'catalog.rajasthan_economy_agriculture_and_livestock_land_revenue_collection',
      'catalog.rajasthan_economy_minerals_and_industry_mining_economy',
      'catalog.rajasthan_economy_minerals_and_industry_glass_and_chemical_industries',
      'catalog.rajasthan_economy_minerals_and_industry_wool_and_engineering_industries',
      'catalog.rajasthan_economy_trade_and_commerce_export_commodities',
      'catalog.rajasthan_polity_and_administration_state_government_governor',
      'catalog.rajasthan_polity_and_administration_local_self_government_panchayati_raj',
    ];
    for (final conceptId in chapterNineConcepts) {
      expect(chapterNine.any((item) => item.conceptId == conceptId), isTrue, reason: conceptId);
      expect((await LocalQuestionBankDrafts.loadForConcept(conceptId)).isNotEmpty, isTrue, reason: conceptId);
    }
    expect(chapterNine.where((item) => item.conceptId == 'catalog.rajasthan_polity_and_administration_state_government_governor').length, 25);
  });

  test('local draft IDs are unique and never marked verified', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    expect(items.map((item) => item.oneLinerId).toSet().length, 3036);
    expect(items.any((item) => item.verificationStatus == 'VERIFIED'), isFalse);
    expect(items.every((item) => item.languageCode == 'hi'), isTrue);
    expect(items.every((item) => item.sourceUrl?.startsWith('https://') == true), isTrue);
    expect(items.every((item) => item.sourceEvidence.trim().isNotEmpty), isTrue);
    expect(
      items.firstWhere((item) => item.oneLinerId == 'ch2_KAL-001').questionText,
      'कालीबंगा राजस्थान के किस जिले में स्थित है?',
    );
  });

  test('bundled Rajasthan parallel and dynasty candidates are packaged for offline study', () async {
    final parallelJson = jsonDecode(
      await rootBundle.loadString('assets/question_bank/rajasthan_parallel_subjects_drafts.json'),
    ) as Map<String, dynamic>;
    final parallel = (parallelJson['items'] as List).cast<Map<String, dynamic>>();
    final historyParallel = (jsonDecode(
      await rootBundle.loadString('assets/question_bank/rajasthan_history_parallel_drafts.json'),
    ) as List).cast<Map<String, dynamic>>();
    final adhyayan = jsonDecode(
      await rootBundle.loadString('assets/question_bank/rajasthan_adhyayan_class9_part1_drafts.json'),
    ) as Map<String, dynamic>;
    final adhyayanRows = (adhyayan['items'] as List).cast<Map<String, dynamic>>();

    expect(parallel.length, 1052);
    expect(historyParallel.length, 166);
    expect(adhyayanRows.length, 74);
    expect(adhyayanRows.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(adhyayanRows.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(adhyayanRows.every((item) => (item['source_url'] as String).contains('Rajasthan-Adhyan-Bhag1.pdf')), isTrue);
    expect(adhyayanRows.map((item) => item['one_liner_id']).toSet().length, 74);
    final koJano = jsonDecode(
      await rootBundle.loadString('assets/question_bank/rajasthan_ko_jano_class9_part1_drafts.json'),
    ) as Map<String, dynamic>;
    final koJanoRows = (koJano['items'] as List).cast<Map<String, dynamic>>();
    expect(koJanoRows.length, 13);
    expect(koJanoRows.map((item) => item['one_liner_id']).toSet().length, 13);
    expect(koJanoRows.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(koJanoRows.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(koJanoRows.every((item) => (item['source_url'] as String) == 'https://rajeduboard.rajasthan.gov.in/books-2019/books-2026/cls9/rajasthanpart1.pdf'), isTrue);
    expect(koJanoRows.every((item) => (item['source_evidence'] as String).contains('मुद्रित पृ.')), isTrue);
    final koJanoChapters2to8 = jsonDecode(
      await rootBundle.loadString('assets/question_bank/rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json'),
    ) as Map<String, dynamic>;
    final koJanoChapters2to8Rows = (koJanoChapters2to8['items'] as List).cast<Map<String, dynamic>>();
    expect(koJanoChapters2to8Rows.length, 300);
    expect(koJanoChapters2to8Rows.map((item) => item['one_liner_id']).toSet().length, 300);
    expect(koJanoChapters2to8Rows.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(koJanoChapters2to8Rows.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(koJanoChapters2to8Rows.every((item) => (item['source_url'] as String) == 'https://rajeduboard.rajasthan.gov.in/books-2019/books-2026/cls9/rajasthanpart1.pdf'), isTrue);
    expect(koJanoChapters2to8Rows.every((item) => (item['source_evidence'] as String).contains('मुद्रित पृ.')), isTrue);
    expect(koJanoChapters2to8Rows.map((item) => (item['source_evidence'] as String).split('अध्याय ').last.split(' |').first).toSet(), {'2','3','4','5','6','7','8'});
    final classTenPart2 = jsonDecode(
      await rootBundle.loadString('assets/question_bank/rajasthan_ko_jano_class10_part2_chapter1_drafts.json'),
    ) as Map<String, dynamic>;
    final classTenPart2Rows = (classTenPart2['items'] as List).cast<Map<String, dynamic>>();
    expect(classTenPart2Rows.length, 33);
    expect(classTenPart2Rows.map((item) => item['one_liner_id']).toSet().length, 33);
    expect(classTenPart2Rows.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    expect(classTenPart2Rows.every((item) => item['language_code'] == 'hi'), isTrue);
    expect(classTenPart2Rows.every((item) => (item['source_evidence'] as String).contains('PDF पृ.')), isTrue);
    expect(classTenPart2Rows.every((item) => (item['source_evidence'] as String).contains('मुद्रित पृ.')), isTrue);
    expect(408 + historyParallel.length + parallel.length + adhyayanRows.length + koJanoRows.length + koJanoChapters2to8Rows.length + classTenPart2Rows.length, 2046);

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
      'राजस्थान भूगोल': 240,
      'राजस्थान राजव्यवस्था एवं प्रशासन': 217,
      'राजस्थान कला एवं संस्कृति': 412,
      'राजस्थान इतिहास': 25,
      'राजस्थान अर्थव्यवस्था': 158,
    });

    final cementItems = await LocalQuestionBankDrafts.loadForConcept(
      'catalog.rajasthan_economy_minerals_and_industry_cement_industry',
    );
    expect(cementItems.length, 15);
    for (var number = 1; number <= 6; number++) {
      final id = 'RECO-CEM-${number.toString().padLeft(3, '0')}';
      final item = cementItems.singleWhere((candidate) => candidate.oneLinerId == id);
      expect(item.languageCode, 'hi');
      expect(item.verificationStatus, 'NEEDS_REVIEW');
      expect(item.sourceUrl, startsWith('https://mines.rajasthan.gov.in/'));
      expect(item.sourceEvidence, contains('अंतिम अद्यतन: 03-12-2026'));
    }

    final expectedNewBatch = <String, String>{
      ...{
        for (var n = 1; n <= 5; n++) 'RGEO-CEN-${n.toString().padLeft(3, '0')}': 'rajswasthya.rajasthan.gov.in',
        for (var n = 1; n <= 6; n++) 'RPO-MUN-${n.toString().padLeft(3, '0')}': 'legislative.gov.in',
        for (var n = 1; n <= 5; n++) 'RPO-DIS-${n.toString().padLeft(3, '0')}': 'jankalyanfile.rajasthan.gov.in',
        for (var n = 1; n <= 5; n++) 'RAC-MEW-${n.toString().padLeft(3, '0')}': 'rajeduboard.rajasthan.gov.in',
        for (var n = 1; n <= 5; n++) 'RECO-EMP-${n.toString().padLeft(3, '0')}': 'employment.livelihoods.rajasthan.gov.in',
        for (var n = 1; n <= 10; n++) 'RAC-HF-${n.toString().padLeft(3, '0')}': 'whc.unesco.org',
        for (var n = 1; n <= 9; n++) 'RPO-REV-${n.toString().padLeft(3, '0')}': 'landrevenue.rajasthan.gov.in',
        'RPO-REV-010': 'apnakhata.rajasthan.gov.in',
        for (var n = 1; n <= 8; n++) 'RAC-HAV-${n.toString().padLeft(3, '0')}': 'tourism.rajasthan.gov.in',
        for (var n = 1; n <= 10; n++) 'RPO-POL-${n.toString().padLeft(3, '0')}': 'police.rajasthan.gov.in',
        for (var n = 1; n <= 10; n++) 'RAC-SW-${n.toString().padLeft(3, '0')}': 'tourism.rajasthan.gov.in',
        for (var n = 1; n <= 9; n++) 'RPO-RTI-${n.toString().padLeft(3, '0')}': 'devasthan.rajasthan.gov.in',
        'RPO-RTI-010': 'indiacode.nic.in',
        for (var n = 1; n <= 10; n++) 'RPO-WCC-${n.toString().padLeft(3, '0')}': 'indiacode.nic.in',
        for (var n = 11; n <= 15; n++) 'RPO-WCC-${n.toString().padLeft(3, '0')}': 'sje.rajasthan.gov.in',
        for (var n = 16; n <= 20; n++) 'RPO-WCC-${n.toString().padLeft(3, '0')}': 'indiacode.nic.in',
        for (var n = 1; n <= 19; n++) 'RAC-TEM-${n.toString().padLeft(3, '0')}': 'rajeduboard.rajasthan.gov.in',
        for (var n = 1; n <= 15; n++) 'RAC-CHH-${n.toString().padLeft(3, '0')}': 'tourism.rajasthan.gov.in',
        for (var n = 1; n <= 22; n++) 'RAC-DIA-${n.toString().padLeft(3, '0')}': 'rajeduboard.rajasthan.gov.in',
        for (var n = 1; n <= 2; n++) 'RAC-BHIL-${n.toString().padLeft(3, '0')}': 'sje.rajasthan.gov.in',
        for (var n = 1; n <= 2; n++) 'RAC-MEE-${n.toString().padLeft(3, '0')}': 'sje.rajasthan.gov.in',
        for (var n = 1; n <= 2; n++) 'RAC-GAR-${n.toString().padLeft(3, '0')}': 'sje.rajasthan.gov.in',
        for (var n = 1; n <= 18; n++) 'RECO-PF-${n.toString().padLeft(3, '0')}': 'finance.rajasthan.gov.in',
        for (var n = 1; n <= 64; n++) 'RAC-DRESS-${n.toString().padLeft(3, '0')}': 'rajeduboard.rajasthan.gov.in',
        for (var n = 1; n <= 4; n++) 'RLOC-${n.toString().padLeft(3, '0')}': 'foundation.rajasthan.gov.in',
        for (var n = 1; n <= 4; n++) 'RARG-${n.toString().padLeft(3, '0')}': 'environment.rajasthan.gov.in',
        for (var n = 1; n <= 3; n++) 'REPL-${n.toString().padLeft(3, '0')}': 'foundation.rajasthan.gov.in',
        for (var n = 1; n <= 6; n++) 'RECO-IND-${n.toString().padLeft(3, '0')}': 'riico.rajasthan.gov.in',
        for (var n = 1; n <= 4; n++) 'RECO-SOLAR-${n.toString().padLeft(3, '0')}': 'energy.rajasthan.gov.in',
        for (var n = 1; n <= 3; n++) 'RECO-WIND-${n.toString().padLeft(3, '0')}': 'energy.rajasthan.gov.in',
        for (var n = 1; n <= 3; n++) 'RECO-POWER-${n.toString().padLeft(3, '0')}': 'energy.rajasthan.gov.in',
        for (var n = 1; n <= 5; n++) 'RECO-HER-${n.toString().padLeft(3, '0')}': 'tourism.rajasthan.gov.in',
        for (var n = 4; n <= 6; n++) 'RAC-PUSH-${n.toString().padLeft(3, '0')}': 'tourism.rajasthan.gov.in',
        for (var n = 1; n <= 11; n++) 'RGEO-CHM-${n.toString().padLeft(3, '0')}': 'cwc.gov.in',
        for (var n = 1; n <= 6; n++) 'RGEO-CHM-TUR-${n.toString().padLeft(3, '0')}': 'tourism.rajasthan.gov.in',
      },
    };
    for (final entry in expectedNewBatch.entries) {
      final item = parallel.singleWhere((candidate) => candidate['one_liner_id'] == entry.key);
      expect(item['source_url'], contains(entry.value), reason: entry.key);
      expect(item['verification_status'], 'NEEDS_REVIEW', reason: entry.key);
      expect(item['language_code'], 'hi', reason: entry.key);
      expect((item['source_evidence'] as String).trim().isNotEmpty, isTrue, reason: entry.key);
    }

    final policeSuperintendence =
        parallel.singleWhere((item) => item['one_liner_id'] == 'RPO-POL-001');
    expect(policeSuperintendence['answer_text'], 'राजस्थान राज्य सरकार के पास।');
    expect(policeSuperintendence['source_evidence'], contains('Section 12'));
    final stepwellStairCount =
        parallel.singleWhere((item) => item['one_liner_id'] == 'RAC-SW-006');
    expect(stepwellStairCount['answer_text'], 'लगभग 3,500 सीढ़ियाँ।');
    expect(stepwellStairCount['source_evidence'], contains('3,500'));

    final rtiDeadline =
        parallel.singleWhere((item) => item['one_liner_id'] == 'RPO-RTI-003');
    expect(rtiDeadline['answer_text'], 'अधिनियम के अधिनियमन से 120 दिन।');
    expect(rtiDeadline['source_evidence'], contains('Section 4(1)(b)'));
    final womenComposition =
        parallel.singleWhere((item) => item['one_liner_id'] == 'RPO-WCC-003');
    expect(womenComposition['answer_text'], 'अधिकतम चार सदस्य, जिनमें सदस्य-सचिव भी शामिल है।');
    expect(womenComposition['source_evidence'], contains('Section 3(2)'));
    final childCommission =
        parallel.singleWhere((item) => item['one_liner_id'] == 'RPO-WCC-011');
    expect(childCommission['answer_text'], '23 फरवरी 2010 को।');
    expect(childCommission['source_evidence'], contains('23 February 2010'));

    final dressOrnaments = parallel.where((item) => item['concept_id'] == 'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_traditional_dress_and_ornaments').toList();
    expect(dressOrnaments.length, 72);

    // Batch 26: keep the printed-book page locator and the PDF's 1-based page
    // fragment aligned. In this source PDF, the PDF page is printed page + 10.
    for (var number = 1; number <= 64; number++) {
      final candidateId = 'RAC-DRESS-${number.toString().padLeft(3, '0')}';
      final candidate = dressOrnaments.singleWhere(
        (item) => item['one_liner_id'] == candidateId,
      );
      final printedPage = number <= 9 || (number >= 41 && number <= 43)
          ? 59
          : (number >= 10 && number <= 14) || (number >= 44 && number <= 46)
              ? 60
              : (number >= 15 && number <= 23) || (number >= 47 && number <= 49)
                  ? 61
                  : (number >= 24 && number <= 30) || (number >= 50 && number <= 58)
                      ? 62
                      : 63;
      expect(
        candidate['source_evidence'],
        contains('मुद्रित पृ. $printedPage'),
        reason: candidateId,
      );
      expect(
        candidate['source_url'],
        startsWith('https://rajeduboard.rajasthan.gov.in/books-2019/books-2022/cls10/HistorynCulture.pdf#page='),
        reason: candidateId,
      );
      expect(
        candidate['source_url'],
        endsWith('#page=${printedPage + 10}'),
        reason: candidateId,
      );
    }
    expect(dressOrnaments.every((item) => item['verification_status'] == 'NEEDS_REVIEW'), isTrue);
    final addendumAnswers = <String, String>{
      'RAC-DRESS-041': 'अटापटी अमरशाही, उदयशाही, खंजरशाही, शिवशाही, विजयशाही और शाहजहानी।',
      'RAC-DRESS-044': 'रुई (कपास) से।',
      'RAC-DRESS-047': 'चौकड़ी, चौकड़ी का जाल, पतंगा और धनक।',
      'RAC-DRESS-048': 'इसमें चमकीली गुलाबी धारियाँ होती थीं।',
      'RAC-DRESS-053': 'टुकरी; जालोर और मारोठ में।',
      'RAC-DRESS-054': 'छतापटी (Chatapati)।',
      'RAC-DRESS-058': 'रेशम के मोटे टाँकों से कढ़ाई करके बीच-बीच में काँच के टुकड़े लगाए जाते थे।',
      'RAC-DRESS-061': 'नथ, बेसर, बारी, बोगली, कांटा, चूनी, चोप और भँवरकड़ी।',
      'RAC-DRESS-062': 'कड़ा, लंगर, पायल, पायजेब, घुँघरू, नूपुर, झाँझर और नेवरी।',
      'RAC-DRESS-063': 'गले में हँसुली, हाथों और पैरों में कड़े तथा कानों में मोती या लौंग।',
      'RAC-DRESS-064': 'कड़ूल्या।',
    };
    for (final entry in addendumAnswers.entries) {
      final item = dressOrnaments.singleWhere((candidate) => candidate['one_liner_id'] == entry.key);
      expect(item['answer_text'], entry.value);
      expect(item['verification_status'], 'NEEDS_REVIEW');
      expect(item['source_evidence'], contains('आधिकारिक searchable PDF text से मिलान किया'));
    }

    expect(dressOrnaments.singleWhere((item) => item['one_liner_id'] == 'RAC-DRESS-021')['answer_text'],
      'एक ओर तिरछी धारियाँ लहरिया कहलाती हैं; दोनों ओर से आकर एक-दूसरे को काटने वाली धारियाँ मोठड़ा कहलाती हैं।');
    expect(dressOrnaments.singleWhere((item) => item['one_liner_id'] == 'RAC-DRESS-014')['answer_text'], 'सिलाई, रंगाई और छपाई।');
    expect(dressOrnaments.singleWhere((item) => item['one_liner_id'] == 'RAC-DRESS-039')['answer_text'],
      'कानों में मुर्कियाँ, लौंग, झाले और छेलकड़ी; हाथों में बाजूबंद, कड़ा और नरमुख।');
    final historyIds = historyParallel
        .map((item) => item['one_liner_id'] as String)
        .toSet();
    for (var number = 1; number <= 5; number++) {
      expect(historyIds.contains('HIS-BEG-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 6; number++) {
      expect(historyIds.contains('HIS-RAT-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 5; number++) {
      expect(historyIds.contains('HIS-BIJ-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 5; number++) {
      expect(historyIds.contains('HIS-KAC-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 5; number++) {
      expect(historyIds.contains('HIS-KHA-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 11; number++) {
      expect(historyIds.contains('HIS-BK-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 6; number++) {
      expect(historyIds.contains('HIS-DEW-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 5; number++) {
      expect(historyIds.contains('HIS-INS-${number.toString().padLeft(3, '0')}'), isTrue);
      expect(historyIds.contains('HIS-COIN-${number.toString().padLeft(3, '0')}'), isTrue);
      expect(historyIds.contains('HIS-CP-${number.toString().padLeft(3, '0')}'), isTrue);
      expect(historyIds.contains('HIS-FORT-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 5; number++) {
      expect(historyIds.contains('HIS-T1818-${number.toString().padLeft(3, '0')}'), isTrue);
      expect(historyIds.contains('HIS-EKI-${number.toString().padLeft(3, '0')}'), isTrue);
      expect(historyIds.contains('HIS-1857-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    expect(
      historyParallel.every((item) => item['verification_status'] == 'NEEDS_REVIEW'),
      isTrue,
    );
    for (var number = 1; number <= 5; number++) {
      expect(parallel.any((item) => item['one_liner_id'] == 'RGEO-CROP-${number.toString().padLeft(3, '0')}'), isTrue);
      expect(parallel.any((item) => item['one_liner_id'] == 'RGEO-LIVE-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    final allIds = [
      ...parallel.map((item) => item['one_liner_id'] as String),
      ...historyIds,
    ];
    expect(allIds.toSet().length, allIds.length);

    for (var number = 1; number <= 7; number++) {
      expect(historyIds.contains('HIS-BHA-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 9; number++) {
      expect(historyIds.contains('HIS-HAD-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    for (var number = 1; number <= 8; number++) {
      expect(historyIds.contains('HIS-HAL-${number.toString().padLeft(3, '0')}'), isTrue);
    }
    expect(
      historyParallel.every((item) =>
        item['source_url'] is String &&
        (item['source_url'] as String).startsWith('https://') &&
        item['source_evidence'] is String &&
        (item['source_evidence'] as String).trim().isNotEmpty),
      isTrue,
    );
    final expectedNewParallelIds = <String>{
      for (var number = 75; number <= 82; number++) 'RGEO-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 6; number++) 'RPO-CM-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 8; number++) 'RAC-TEE-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 6; number++) 'RAC-PHAD-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 8; number++) 'RAC-BLU-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 8; number++) 'RAC-THE-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 8; number++) 'RAC-KIS-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 8; number++) 'RAC-BAN-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 12; number++) 'RAC-LAH-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 10; number++) 'RECO-HAND-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 9; number++) 'RGEO-SAB-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 30; number++) 'RPO-PS-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 10; number++) 'RAC-DF-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 19; number++) 'RECO-RR-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 12; number++) 'RGEO-DAM-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 8; number++) 'RPO-ZP-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 6; number++) 'RAC-GHO-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 9; number++) 'RECO-COOP-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 6; number++) 'RGEO-SOIL-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 8; number++) 'RPO-SIC-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RAC-BHAV-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 10; number++) 'RAC-HF-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 10; number++) 'RPO-REV-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 8; number++) 'RAC-HAV-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 10; number++) 'RPO-POL-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 10; number++) 'RAC-SW-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RECO-DT-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RGEO-NV-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RPO-RPSC-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RAC-TT-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RECO-WT-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RGEO-DRO-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RPO-SHRC-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RAC-MAAN-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RECO-PLAN-${number.toString().padLeft(3, '0')}',
      for (var number = 1; number <= 5; number++) 'RGEO-MET-${number.toString().padLeft(3, '0')}',
    };
    expect(expectedNewParallelIds.difference(allIds.toSet()), isEmpty);

  });

  test('2026-12-12 river increment is available offline with corrected Banas relationship', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final byId = {for (final item in items) item.oneLinerId: item};
    final expected = <String, String>{
      for (var n = 1; n <= 7; n++) 'RGEO-LUN-${n.toString().padLeft(3, '0')}': 'phedwater.rajasthan.gov.in',
      for (var n = 1; n <= 5; n++) 'RGEO-BAN-${n.toString().padLeft(3, '0')}': 'environment.rajasthan.gov.in',
      for (var n = 1; n <= 6; n++) 'RGEO-MAH-${n.toString().padLeft(3, '0')}': 'phedwater.rajasthan.gov.in',
    };
    expect(expected.length, 18);
    for (final entry in expected.entries) {
      final item = byId[entry.key]!;
      expect(item.conceptId, contains('catalog.rajasthan_geography_rivers_and_drainage_'));
      expect(item.languageCode, 'hi');
      expect(item.verificationStatus, 'NEEDS_REVIEW');
      expect(item.sourceUrl, contains(entry.value));
      expect(item.sourceEvidence, contains('मुद्रित पृ.'));
    }
    expect(items.where((item) => item.conceptId == 'catalog.rajasthan_geography_rivers_and_drainage_luni_river').length, 9);
    expect(items.where((item) => item.conceptId == 'catalog.rajasthan_geography_rivers_and_drainage_banas_river').length, 7);
    expect(items.where((item) => item.conceptId == 'catalog.rajasthan_geography_rivers_and_drainage_mahi_river').length, 10);
    final corrected = byId['RGEO-011']!;
    expect(corrected.questionText, 'बनास नदी किस नदी की सहायक नदी है?');
    expect(corrected.answerText, 'चंबल नदी की।');
    expect(corrected.sourceUrl, contains('environment.rajasthan.gov.in'));
    expect(corrected.verificationStatus, 'NEEDS_REVIEW');
  });


  test('2026-12-12 Phase 6.56 depth increment adds 42 sourced Hindi candidates', () async {
    final parallelJson = jsonDecode(await rootBundle.loadString('assets/question_bank/rajasthan_parallel_subjects_drafts.json')) as Map<String, dynamic>;
    final parallel = (parallelJson['items'] as List).cast<Map<String, dynamic>>();
    final hosts = <String, String>{
      ...{for (var n=1;n<=6;n++) 'RGEO-RNF-${n.toString().padLeft(3,'0')}':'imdpune.gov.in'},
      ...{for (var n=1;n<=6;n++) 'RGEO-CRG-${n.toString().padLeft(3,'0')}':'imdpune.gov.in'},
      ...{for (var n=1;n<=8;n++) 'RGEO-IRR-${n.toString().padLeft(3,'0')}':'finance.rajasthan.gov.in'},
      ...{for (var n=1;n<=6;n++) 'RECO-AH-${n.toString().padLeft(3,'0')}':'finance.rajasthan.gov.in'},
      ...{for (var n=1;n<=8;n++) 'RPO-HC-${n.toString().padLeft(3,'0')}':'ecommitteesci.gov.in'},
      ...{for (var n=1;n<=8;n++) 'RPO-SFC-${n.toString().padLeft(3,'0')}':'finance.rajasthan.gov.in'},
    };
    expect(hosts.length, 42);
    final conceptCounts = <String,int>{};
    for(final item in parallel){final key=item['concept_id'] as String;conceptCounts[key]=(conceptCounts[key]??0)+1;}
    expect(conceptCounts['catalog.rajasthan_geography_climate_and_environment_rainfall'],7);
    expect(conceptCounts['catalog.rajasthan_geography_climate_and_environment_climate_regions'],8);
    expect(conceptCounts['catalog.rajasthan_geography_agriculture_and_resources_irrigation'],10);
    expect(conceptCounts['catalog.rajasthan_economy_agriculture_and_livestock_animal_husbandry'],7);
    expect(conceptCounts['catalog.rajasthan_polity_and_administration_state_government_rajasthan_high_court'],10);
    expect(conceptCounts['catalog.rajasthan_polity_and_administration_rajasthan_state_institutions_state_finance_commission'],10);
    for(final entry in hosts.entries){
      final item=parallel.singleWhere((candidate)=>candidate['one_liner_id']==entry.key);
      expect(item['source_url'],contains(entry.value),reason:entry.key);
      expect(item['verification_status'],'NEEDS_REVIEW',reason:entry.key);
      expect(item['language_code'],'hi',reason:entry.key);
      expect((item['source_evidence'] as String).trim().isNotEmpty,isTrue,reason:entry.key);
      expect((item['question_text'] as String).endsWith('?'),isTrue,reason:entry.key);
    }
  });

  test('Gilund additions use ASI entry 126 locators and stay NEEDS_REVIEW', () async {
    final items = await LocalQuestionBankDrafts.loadForConcept(
      'catalog.rajasthan_history_ancient_history_ahar_banas_culture',
    );
    expect(items.length, 67);
    for (var number = 49; number <= 57; number++) {
      final id = 'ch2_AHB-${number.toString().padLeft(3, '0')}';
      final item = items.singleWhere((candidate) => candidate.oneLinerId == id);
      expect(item.languageCode, 'hi');
      expect(item.verificationStatus, 'NEEDS_REVIEW');
      expect(item.sourceUrl, contains('ignca.gov.in/Asi_data/88329.pdf#page=186'));
      expect(item.sourceEvidence, contains('entry 126'));
      expect(item.sourceEvidence, contains('printed p. 167'));
    }
  });


  test('2026-12-12 Thar Desert one-liners are available offline as review-only notes', () async {
    final items = await LocalQuestionBankDrafts.loadForConcept(
      'catalog.rajasthan_geography_location_and_physical_features_thar_desert',
    );
    expect(items.length, 10);
    final expectedHosts = <String, String>{
      'RGEO-THAR-004': 'forest.rajasthan.gov.in',
      'RGEO-THAR-005': 'forest.rajasthan.gov.in',
      'RGEO-THAR-006': 'environment.rajasthan.gov.in',
      'RGEO-THAR-007': 'environment.rajasthan.gov.in',
      'RGEO-THAR-008': 'environment.rajasthan.gov.in',
    };
    expect(expectedHosts.length, 5);
    for (final entry in expectedHosts.entries) {
      final item = items.singleWhere((candidate) => candidate.oneLinerId == entry.key);
      expect(item.languageCode, 'hi');
      expect(item.verificationStatus, 'NEEDS_REVIEW');
      expect(item.sourceUrl, contains(entry.value));
      expect(item.sourceEvidence, contains('printed p.'));
      expect(item.questionText.trim().isNotEmpty, isTrue);
      expect(item.answerText.trim().isNotEmpty, isTrue);
    }
    expect(items.where((item) => item.oneLinerId.startsWith('RGEO-THAR-')).length, 5);
  });


  test('RBSE Class X Part 2 Chapter 2 parallel mirror candidates remain review-only', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final parallel = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 47 && number <= 59;
    }).toList(growable: false);
    expect(parallel.length, 13);
    expect(parallel.map((item) => item.oneLinerId).toSet().length, 13);
    expect(parallel.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(parallel.every((item) => item.languageCode == 'hi'), isTrue);
    expect(parallel.every((item) => item.sourceUrl?.contains('apnigovt.com') ?? false), isTrue);
    expect(parallel.every((item) => item.sourceEvidence.contains('मिलान नहीं किया गया')), isTrue);
    expect(parallel.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    expect(parallel.every((item) => (item.questionText.endsWith('?') || item.questionText.endsWith('।'))), isTrue);
    final expectedConceptCounts = <String, int>{
      'catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura_culture': 2,
      'catalog.rajasthan_history_ancient_history_kalibangan': 5,
      'catalog.rajasthan_history_ancient_history_ahar_banas_culture': 4,
      'catalog.rajasthan_history_ancient_history_bairat': 2,
    };
    for (final entry in expectedConceptCounts.entries) {
      expect(parallel.where((item) => item.conceptId == entry.key).length,
          entry.value, reason: entry.key);
    }
    expect(parallel.singleWhere((item) => item.oneLinerId == 'RKJ10P2-049').answerText,
        'क्रमशः 7.2 मीटर, 3.6 मीटर और 1.8 मीटर।');
    expect(parallel.singleWhere((item) => item.oneLinerId == 'RKJ10P2-054').answerText,
        'छह चूल्हे।');
  });


  test('RBSE Class X Part 2 Chapter 6 drafts are source-located, unique and mapped to canonical concepts', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final chapterSix = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 367 && number <= 490;
    }).toList(growable: false);
    expect(chapterSix.length, 124);
    expect(chapterSix.map((item) => item.oneLinerId).toSet().length, 124);
    expect(chapterSix.every((item) => item.languageCode == 'hi'), isTrue);
    expect(chapterSix.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(chapterSix.every((item) => item.sourceUrl?.contains('Rajasthanpart2_') ?? false), isTrue);
    expect(chapterSix.every((item) => item.sourceEvidence.contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(chapterSix.every((item) => item.sourceEvidence.contains('PDF पृ.')), isTrue);
    expect(chapterSix.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    expect(chapterSix.every((item) => (item.questionText.endsWith('?') || item.questionText.endsWith('।'))), isTrue);
    for (final conceptId in <String>[
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_causes_cartridge',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_national_spread',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_cantonments',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_nasirabad_neemuch',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_other_states',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_auwa_erinpura',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_kota',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_tantya_tope',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_leaders_nature',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_consequences',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_kota',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_auwa_erinpura',
      'catalog.rajasthan_history_freedom_movement_and_integration_revolt_1857_leaders_nature',
    ]) {
      expect(chapterSix.any((item) => item.conceptId == conceptId), isTrue, reason: conceptId);
      expect((await LocalQuestionBankDrafts.loadForConcept(conceptId)).isNotEmpty, isTrue);
    }
  });


  test('RBSE Class X Part 2 Chapter 7 drafts are source-located, unique and mapped to canonical concepts', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final chapterSeven = items.where((item) {
      final id = item.oneLinerId;
      final number = int.tryParse(id.split('-').last) ?? 0;
      return id.startsWith('RKJ10P2-') && number >= 491 && number <= 676;
    }).toList(growable: false);
    expect(chapterSeven.length, 186);
    expect(chapterSeven.map((item) => item.oneLinerId).toSet().length, 186);
    expect(chapterSeven.first.oneLinerId, 'RKJ10P2-491');
    expect(chapterSeven.last.oneLinerId, 'RKJ10P2-676');
    expect(chapterSeven.every((item) => item.languageCode == 'hi'), isTrue);
    expect(chapterSeven.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(chapterSeven.every((item) => item.sourceUrl?.contains('Rajasthanpart2_') ?? false), isTrue);
    expect(chapterSeven.every((item) => item.sourceEvidence.contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(chapterSeven.every((item) => item.sourceEvidence.contains('PDF पृ.')), isTrue);
    expect(chapterSeven.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    expect(chapterSeven.every((item) => item.questionText.endsWith('?') || item.questionText.endsWith('।')), isTrue);
    for (final conceptId in <String>[
      'catalog.rajasthan_history_freedom_movement_and_integration_public_awareness_press_literature',
      'catalog.rajasthan_history_freedom_movement_and_integration_freedom_fighters',
      'catalog.rajasthan_history_freedom_movement_and_integration_women_freedom_fighters',
      'catalog.rajasthan_history_peasant_and_tribal_movements_bijolia_movement',
      'catalog.rajasthan_history_peasant_and_tribal_movements_begun_movement',
      'catalog.rajasthan_history_peasant_and_tribal_movements_alwar_meo_movement',
      'catalog.rajasthan_history_peasant_and_tribal_movements_marwar_peasant_movement',
      'catalog.rajasthan_history_peasant_and_tribal_movements_shekhawati_peasant_movement',
      'catalog.rajasthan_history_peasant_and_tribal_movements_bikaner_peasant_movement',
      'catalog.rajasthan_history_peasant_and_tribal_movements_bundi_peasant_movement',
      'catalog.rajasthan_history_peasant_and_tribal_movements_tribal_resistance',
      'catalog.rajasthan_history_peasant_and_tribal_movements_govind_guru_mangarh',
      'catalog.rajasthan_history_peasant_and_tribal_movements_eki_movement',
      'catalog.rajasthan_history_peasant_and_tribal_movements_meena_mer_resistance',
      'catalog.rajasthan_history_peasant_and_tribal_movements_praja_mandal_movements',
    ]) {
      expect(chapterSeven.any((item) => item.conceptId == conceptId), isTrue, reason: conceptId);
      expect((await LocalQuestionBankDrafts.loadForConcept(conceptId)).isNotEmpty, isTrue, reason: conceptId);
    }
  });


  test('RBSE Class X Part 2 Chapter 10 drafts are source-located, unique and mapped to offline concepts', () async {
    final items = await LocalQuestionBankDrafts.loadAll();
    final chapterTen = items.where((item) {
      final number = int.tryParse(item.oneLinerId.split('-').last) ?? 0;
      return item.oneLinerId.startsWith('RKJ10P2-') && number >= 878 && number <= 1023;
    }).toList(growable: false);
    expect(chapterTen.length, 146);
    expect(chapterTen.map((item) => item.oneLinerId).toSet().length, 146);
    expect(chapterTen.first.oneLinerId, 'RKJ10P2-878');
    expect(chapterTen.last.oneLinerId, 'RKJ10P2-1023');
    expect(chapterTen.every((item) => item.languageCode == 'hi'), isTrue);
    expect(chapterTen.every((item) => item.verificationStatus == 'NEEDS_REVIEW'), isTrue);
    expect(chapterTen.every((item) => item.sourceUrl?.contains('Rajasthanpart2_') ?? false), isTrue);
    expect(chapterTen.every((item) => item.sourceEvidence.contains('अध्याय 10')), isTrue);
    expect(chapterTen.every((item) => item.sourceEvidence.contains('4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb')), isTrue);
    expect(chapterTen.every((item) => item.sourceEvidence.contains('PDF पृ.')), isTrue);
    expect(chapterTen.every((item) => item.sourceEvidence.contains('मुद्रित पृ.')), isTrue);
    final expected = <String, int>{
      'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_dnt_nt_snt_communities': 21,
      'catalog.rajasthan_economy_trade_and_commerce_banjara_traditional_trade': 6,
      'catalog.rajasthan_economy_minerals_and_industry_gadia_lohar_iron_craft': 5,
      'catalog.rajasthan_economy_agriculture_and_livestock_rabari_pastoral_economy': 5,
      'catalog.rajasthan_art_and_culture_folk_dance_and_music_kalbelia_dance': 6,
      'catalog.rajasthan_art_and_culture_language_tribes_and_traditions_folk_deities': 5,
      'catalog.rajasthan_polity_and_administration_administration_and_law_nomadic_community_welfare': 24,
      'catalog.rajasthan_economy_planning_and_development_panch_gaurav_program': 14,
      'catalog.rajasthan_economy_agriculture_and_livestock_agricultural_and_livestock_welfare_schemes': 3,
      'catalog.rajasthan_geography_lakes_dams_and_canals_groundwater_conservation_and_jal_jeevan': 5,
      'catalog.rajasthan_economy_energy_and_infrastructure_solar_energy': 7,
      'catalog.rajasthan_economy_energy_and_infrastructure_road_and_rail_infrastructure': 3,
      'catalog.rajasthan_economy_energy_and_infrastructure_civil_aviation_and_air_connectivity': 3,
      'catalog.rajasthan_economy_energy_and_infrastructure_urban_development_and_housing': 4,
      'catalog.rajasthan_economy_minerals_and_industry_industrial_policy_msme_clusters': 6,
      'catalog.rajasthan_economy_minerals_and_industry_mining_economy': 5,
      'catalog.rajasthan_geography_climate_and_environment_natural_vegetation': 3,
      'catalog.rajasthan_economy_planning_and_development_sports_and_youth_development': 4,
      'catalog.rajasthan_economy_planning_and_development_education_and_scholarship_programmes': 6,
      'catalog.rajasthan_economy_planning_and_development_health_services_and_arogya': 4,
      'catalog.rajasthan_economy_planning_and_development_social_security_and_child_welfare': 3,
      'catalog.rajasthan_economy_planning_and_development_tribal_and_minority_development': 4,
    };
    for (final entry in expected.entries) {
      expect(chapterTen.where((item) => item.conceptId == entry.key).length, entry.value, reason: entry.key);
      expect((await LocalQuestionBankDrafts.loadForConcept(entry.key)).length, greaterThanOrEqualTo(entry.value), reason: entry.key);
    }
  });

}


// Batch 17 checks include the historical-source and metallic-minerals offline IDs.



