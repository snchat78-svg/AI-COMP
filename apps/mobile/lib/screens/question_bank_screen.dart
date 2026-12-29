import 'package:flutter/material.dart';

import '../api/ai_comp_api_client.dart';
import '../data/local_question_bank_drafts.dart';
import '../data/local_previous_paper_candidates.dart';
import '../data/question_bank_content_sync.dart';
import '../localization/question_bank_labels.dart';
import '../models/preparation_models.dart';

class QuestionBankScreen extends StatefulWidget {
  const QuestionBankScreen({
    super.key,
    required this.api,
    required this.subjectId,
    this.examId,
    this.enableContentSync = true,
    this.contentCache,
    this.previousPapersOnly = false,
  });

  final AiCompApiClient api;
  final String subjectId;
  final String? examId;
  final bool enableContentSync;
  final bool previousPapersOnly;
  final QuestionBankContentCache? contentCache;

  @override
  State<QuestionBankScreen> createState() => _QuestionBankScreenState();
}

class _QuestionBankScreenState extends State<QuestionBankScreen> {
  final TextEditingController _searchController = TextEditingController();
  late Future<List<QuestionBankTopic>> _topicsFuture;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _topicsFuture = _loadAllTopics();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<List<QuestionBankTopic>> _loadAllTopics() async {
    const pageSize = 100;
    const maximumTopics = 10000;
    final topicsById = <String, QuestionBankTopic>{};
    ApiException? topicsApiError;
    var offset = 0;

    try {
      while (offset <= 100000 && topicsById.length < maximumTopics) {
        final page = await widget.api.getQuestionBankTopics(
          widget.subjectId,
          examId: widget.examId,
          limit: pageSize,
          offset: offset,
        );
        if (page.isEmpty) break;
        for (final topic in page) {
          topicsById[topic.conceptId] = topic;
        }
        offset += page.length;
        if (page.length < pageSize) break;
      }
    } on ApiException catch (error) {
      topicsApiError = error;
      // Fall back to bundled topics below. Existing server topics still win
      // when the API is available; local study-note topics fill the gaps.
    }

    if (widget.previousPapersOnly) {
      try {
        final candidates = await LocalPreviousPaperCandidates.loadAll();
        void addLocalTopic({
          required String conceptId,
          required String subject,
          required String topic,
          required String subtopic,
          required String label,
        }) {
          final candidateSubjectLabel =
              questionBankHindiLabel(subject).trim().toLowerCase();
          final selectedSubjectLabel =
              questionBankHindiLabel(widget.subjectId).trim().toLowerCase();
          if (candidateSubjectLabel != selectedSubjectLabel) {
            return;
          }
          topicsById.putIfAbsent(
            conceptId,
            () => QuestionBankTopic(
              conceptId: conceptId,
              label: label.isNotEmpty ? label : subtopic,
              subject: subject,
              topic: topic.isEmpty ? null : topic,
              subtopic: subtopic.isEmpty ? null : subtopic,
              verifiedOneLinerCount: 0,
              pendingOneLinerCount: 0,
            ),
          );
        }

        for (final item in candidates) {
          addLocalTopic(
            conceptId: item.topicLookupId,
            subject: item.subject,
            topic: item.topic,
            subtopic: item.subtopic,
            label: item.subtopic,
          );
          for (final related in item.relatedTopics) {
            addLocalTopic(
              conceptId: related.conceptId,
              subject: related.subject,
              topic: related.topic,
              subtopic: related.subtopic,
              label: related.label,
            );
          }
        }
      } catch (_) {
        // Keep the API result if the local asset cannot be read.
      }
    } else {
      try {
        final localTopics =
            await LocalQuestionBankDrafts.loadTopicsForSubject(widget.subjectId);
        for (final topic in localTopics) {
          topicsById.putIfAbsent(topic.conceptId, () => topic);
        }
      } catch (_) {
        // Online topics remain usable if an offline bundle is damaged.
      }
    }

    if (topicsById.isEmpty && topicsApiError != null) {
      throw topicsApiError;
    }

    final topics = topicsById.values.toList(growable: false);
    topics.sort((a, b) {
      final topicCompare = (a.topic ?? '').toLowerCase().compareTo(
            (b.topic ?? '').toLowerCase(),
          );
      if (topicCompare != 0) return topicCompare;
      final subtopicCompare = (a.subtopic ?? a.label).toLowerCase().compareTo(
            (b.subtopic ?? b.label).toLowerCase(),
          );
      return subtopicCompare != 0 ? subtopicCompare : a.conceptId.compareTo(b.conceptId);
    });
    return topics;
  }

  void _refreshTopics() {
    setState(() {
      _topicsFuture = _loadAllTopics();
    });
  }

  bool _matchesSearch(QuestionBankTopic topic) {
    if (_searchQuery.isEmpty) return true;
    final searchable = <String>[
      topic.label,
      topic.subject,
      if (topic.topic != null) topic.topic!,
      if (topic.subtopic != null) topic.subtopic!,
      questionBankHindiLabel(topic.label),
      questionBankHindiLabel(topic.subject),
      if (topic.topic != null) questionBankHindiLabel(topic.topic!),
      if (topic.subtopic != null) questionBankHindiLabel(topic.subtopic!),
      topic.conceptId,
    ].join(' ').toLowerCase();
    return searchable.contains(_searchQuery);
  }

  Map<String, List<QuestionBankTopic>> _groupTopicsByMainTopic(
    List<QuestionBankTopic> topics,
  ) {
    final groups = <String, List<QuestionBankTopic>>{};
    for (final topic in topics) {
      final mainTopic = topic.topic?.trim().isNotEmpty == true
          ? topic.topic!.trim()
          : topic.subject;
      groups.putIfAbsent(mainTopic, () => <QuestionBankTopic>[]).add(topic);
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.previousPapersOnly
            ? 'Previous Exam — ${questionBankHindiLabel(widget.subjectId)}'
            : widget.examId == null
                ? '${questionBankHindiLabel(widget.subjectId)} — विषय'
                : '${questionBankHindiLabel(widget.subjectId)} — विषय · ${widget.examId}'),
        actions: [
          IconButton(
            tooltip: 'विषय ताज़ा करें',
            onPressed: _refreshTopics,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value.trim().toLowerCase()),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                labelText: 'विषय और उप-विषय खोजें',
                hintText: 'जैसे लूणी नदी या संधि',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'खोज हटाएँ',
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                        icon: const Icon(Icons.clear),
                      ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<QuestionBankTopic>>(
              future: _topicsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: widget.previousPapersOnly
                        ? const Text('विषय और उप-विषय लोड हो रहे हैं…')
                        : const CircularProgressIndicator(),
                  );
                }
                if (snapshot.hasError) {
                  return _QuestionBankMessage(
                    icon: Icons.cloud_off_outlined,
                    title: 'विषय लोड नहीं हो सके',
                    message: 'बाद में पुनः प्रयास करें। सर्वर पर विषय-सूची और आवश्यक डेटाबेस परिवर्तन लागू होने चाहिए।',
                    actionLabel: 'पुनः प्रयास करें',
                    onAction: _refreshTopics,
                  );
                }
                final topics = snapshot.data ?? const <QuestionBankTopic>[];
                if (topics.isEmpty) {
                  return const _QuestionBankMessage(
                    icon: Icons.menu_book_outlined,
                    title: 'अभी कोई विषय सूचीबद्ध नहीं है',
                    message: 'यह विषय सूची में है, लेकिन इसके अध्याय और उप-विषय अभी उपलब्ध नहीं कराए गए हैं।',
                  );
                }
                final filtered = topics.where(_matchesSearch).toList(growable: false);
                final groups = _groupTopicsByMainTopic(filtered);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                      child: Text(
                        '${filtered.length} / ${topics.length} उप-विषय • ${groups.length} मुख्य अध्याय',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Text(
                        widget.previousPapersOnly
                            ? 'मुख्य अध्याय खोलकर उप-विषय चुनें। उपलब्ध स्रोत-आधारित प्रश्न “समीक्षा लंबित” रूप में दिखेंगे; स्वतंत्र विषय-जाँच और जहाँ आवश्यक हो अंतिम उत्तर-कुंजी का मिलान पूरा होने तक इन्हें सत्यापित या क्विज़-योग्य प्रश्न न मानें।'
                            : 'मुख्य अध्याय खोलकर उसके सभी उप-विषय देखें। अध्ययन नोट्स और Previous Exam के वास्तविक प्रश्न अलग रखे गए हैं।',
                      ),
                    ),
                    if (filtered.isEmpty)
                      const Expanded(
                        child: _QuestionBankMessage(
                          icon: Icons.search_off,
                          title: 'कोई मिलता-जुलता विषय नहीं मिला',
                          message: 'दूसरा अध्याय, स्थल, उप-विषय या शब्द खोजें।',
                        ),
                      )
                    else
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          itemCount: groups.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final group = groups.entries.elementAt(index);
                            final childTopics = group.value;
                            Widget buildTopicTile(QuestionBankTopic topic) {
                              return ListTile(
                                contentPadding: const EdgeInsets.only(
                                  left: 24,
                                  right: 16,
                                ),
                                leading: const Icon(Icons.account_tree_outlined),
                                title: Text(questionBankHindiLabel(topic.subtopic ?? topic.label)),
                                subtitle: Text(
                                  widget.previousPapersOnly
                                      ? 'पिछले परीक्षा प्रश्न और उत्तर देखें'
                                      : topic.pendingOneLinerCount > 0
                                          ? '${topic.pendingOneLinerCount} अध्ययन प्रश्नोत्तर • समीक्षा लंबित'
                                          : 'उप-विषय खोलें',
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () {
                                  Navigator.of(context).push<void>(
                                    MaterialPageRoute(
                                      builder: (_) => TopicQuestionBankDetailScreen(
                                        api: widget.api,
                                        topic: topic,
                                        enableContentSync: widget.enableContentSync,
                                        contentCache: widget.contentCache,
                                        initialTabIndex: widget.previousPapersOnly ? 1 : 0,
                                      ),
                                    ),
                                  );
                                },
                              );
                            }

                            return Card(
                              child: widget.previousPapersOnly
                                  ? Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        ListTile(
                                          leading: const CircleAvatar(
                                            child: Icon(Icons.menu_book_outlined),
                                          ),
                                          title: Text(questionBankHindiLabel(group.key)),
                                          subtitle: Text('${childTopics.length} उप-विषय'),
                                        ),
                                        for (final topic in childTopics)
                                          buildTopicTile(topic),
                                      ],
                                    )
                                  : ExpansionTile(
                                      key: PageStorageKey<String>(
                                        'question-bank-main-topic-${group.key}',
                                      ),
                                      initiallyExpanded:
                                          _searchQuery.isNotEmpty || groups.length == 1,
                                      leading: const CircleAvatar(
                                        child: Icon(Icons.menu_book_outlined),
                                      ),
                                      title: Text(questionBankHindiLabel(group.key)),
                                      subtitle: Text('${childTopics.length} उप-विषय'),
                                      children: [
                                        for (final topic in childTopics)
                                          buildTopicTile(topic),
                                      ],
                                    ),
                            );
                          },
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TopicQuestionBankDetailScreen extends StatefulWidget {
  const TopicQuestionBankDetailScreen({
    super.key,
    required this.api,
    required this.topic,
    this.enableContentSync = true,
    this.contentCache,
    this.initialTabIndex = 0,
  });

  final AiCompApiClient api;
  final QuestionBankTopic topic;
  final bool enableContentSync;
  final QuestionBankContentCache? contentCache;
  final int initialTabIndex;

  @override
  State<TopicQuestionBankDetailScreen> createState() =>
      _TopicQuestionBankDetailScreenState();
}

class _TopicQuestionBankDetailScreenState
    extends State<TopicQuestionBankDetailScreen> {
  static const int _pageSize = 100;

  List<TopicOneLinerItem> _oneLiners = const [];
  List<TopicOneLinerItem> _pendingOneLiners = const [];
  List<TopicOneLinerItem> _allPendingOneLiners = const [];
  List<PreviousYearQuestion> _previousQuestions = const [];
  List<LocalPreviousPaperCandidate> _localPreviousCandidates = const [];
  bool _localPreviousLoaded = false;
  int _oneLinerOffset = 0;
  int _pendingOneLinerOffset = 0;
  int _previousOffset = 0;
  bool _oneLinersLoading = false;
  bool _pendingOneLinersLoading = false;
  bool _previousLoading = false;
  bool _oneLinersLoaded = false;
  bool _pendingOneLinersLoaded = false;
  bool _previousLoaded = false;
  bool _oneLinersHasMore = false;
  bool _pendingOneLinersHasMore = false;
  bool _pendingUsingLocalFallback = false;
  bool _previousHasMore = false;
  String? _oneLinersError;
  String? _pendingOneLinersError;
  String? _previousError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadOneLiners(reset: true);
      _loadPendingOneLiners(reset: true);
      _loadPreviousQuestions(reset: true);
    });
  }

  Future<void> _reload() async {
    await Future.wait([
      _loadOneLiners(reset: true),
      _loadPendingOneLiners(reset: true),
      _loadPreviousQuestions(reset: true),
    ]);
  }

  Future<void> _loadOneLiners({bool reset = false}) async {
    if (_oneLinersLoading) return;
    final offset = reset ? 0 : _oneLinerOffset;
    setState(() {
      _oneLinersLoading = true;
      if (reset) {
        _oneLiners = const [];
        _oneLinerOffset = 0;
        _oneLinersLoaded = false;
        _oneLinersHasMore = false;
        _oneLinersError = null;
      }
    });
    try {
      if (widget.enableContentSync) {
        final cache = widget.contentCache ?? QuestionBankContentCache();
        if (reset) {
          try {
            await QuestionBankContentSyncService(
              api: widget.api,
              cache: cache,
            ).sync();
          } catch (_) {
            // A previously verified cache remains usable when the network is down.
          }
        }
        final snapshot = await cache.read();
        if (snapshot != null) {
          final topicItems = snapshot.items
              .where((item) => item.conceptId == widget.topic.conceptId)
              .toList(growable: false);
          final cachedPage = topicItems
              .skip(offset)
              .take(_pageSize)
              .toList(growable: false);
          if (!mounted) return;
          setState(() {
            _oneLiners = reset ? cachedPage : [..._oneLiners, ...cachedPage];
            _oneLinerOffset = offset + cachedPage.length;
            _oneLinersHasMore = _oneLinerOffset < topicItems.length;
            _oneLinersLoading = false;
            _oneLinersLoaded = true;
            _oneLinersError = null;
          });
          return;
        }
      }

      final page = await widget.api.getTopicOneLiners(
        widget.topic.conceptId,
        limit: _pageSize,
        offset: offset,
      );
      if (!mounted) return;
      setState(() {
        _oneLiners = reset ? page : [..._oneLiners, ...page];
        _oneLinerOffset = offset + page.length;
        _oneLinersHasMore = page.length == _pageSize;
        _oneLinersLoading = false;
        _oneLinersLoaded = true;
        _oneLinersError = null;
      });
    } on ApiException {
      if (!mounted) return;
      setState(() {
        _oneLinersLoading = false;
        _oneLinersLoaded = true;
        _oneLinersError = 'सत्यापित प्रश्न लोड नहीं हो सके। पुनः प्रयास करें।';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _oneLinersLoading = false;
        _oneLinersLoaded = _oneLiners.isNotEmpty;
        _oneLinersError = 'सत्यापित प्रश्न लोड नहीं हो सके। इंटरनेट कनेक्शन जाँचकर पुनः प्रयास करें।';
      });
    }
  }

  Future<void> _loadPendingOneLiners({bool reset = false}) async {
    if (_pendingOneLinersLoading) return;

    if (!reset) {
      final page = _allPendingOneLiners
          .skip(_pendingOneLinerOffset)
          .take(_pageSize)
          .toList(growable: false);
      if (!mounted) return;
      setState(() {
        _pendingOneLiners = [..._pendingOneLiners, ...page];
        _pendingOneLinerOffset += page.length;
        _pendingOneLinersHasMore =
            _pendingOneLinerOffset < _allPendingOneLiners.length;
      });
      return;
    }

    setState(() {
      _pendingOneLinersLoading = true;
      _pendingOneLiners = const [];
      _allPendingOneLiners = const [];
      _pendingOneLinerOffset = 0;
      _pendingOneLinersLoaded = false;
      _pendingOneLinersHasMore = false;
      _pendingUsingLocalFallback = false;
      _pendingOneLinersError = null;
    });

    List<TopicOneLinerItem> localItems = const [];
    try {
      localItems = await LocalQuestionBankDrafts.loadForConcept(
        widget.topic.conceptId,
      );
    } catch (_) {
      // The server can still provide the review-pending records.
    }
    localItems = localItems.toList()
      ..sort((a, b) => a.oneLinerId.compareTo(b.oneLinerId));

    // Make the APK-bundled copy visible before waiting on any network request.
    // This keeps the screen usable when migration 0030 is not live yet.
    if (!mounted) return;
    setState(() {
      _allPendingOneLiners = localItems;
      _pendingOneLiners = localItems.take(_pageSize).toList(growable: false);
      _pendingOneLinerOffset = _pendingOneLiners.length;
      _pendingOneLinersHasMore =
          _pendingOneLinerOffset < _allPendingOneLiners.length;
      _pendingUsingLocalFallback = localItems.isNotEmpty;
      // If the offline bundle has no rows for this concept, keep the pending
      // section in a loading state until the server has had a chance to respond.
      // Otherwise the UI can briefly show a false "no questions" empty state.
      _pendingOneLinersLoading = localItems.isEmpty;
      _pendingOneLinersLoaded = localItems.isNotEmpty;
      _pendingOneLinersError = null;
    });

    // Fetch all server pages after the local copy is already readable.
    // The server copy wins for duplicate IDs; the asset fills any DB gaps.
    final remoteItems = <TopicOneLinerItem>[];
    var remoteFailed = false;
    var remoteOffset = 0;
    try {
      while (remoteOffset <= 10000) {
        final page = await widget.api.getPendingTopicOneLiners(
          widget.topic.conceptId,
          limit: _pageSize,
          offset: remoteOffset,
          languageCode: 'hi',
        );
        remoteItems.addAll(page);
        remoteOffset += page.length;
        if (page.length < _pageSize) break;
      }
    } catch (_) {
      remoteFailed = true;
    }

    final mergedById = <String, TopicOneLinerItem>{};
    for (final item in localItems) {
      mergedById[item.oneLinerId] = item;
    }
    for (final item in remoteItems) {
      mergedById[item.oneLinerId] = item;
    }
    final mergedItems = mergedById.values.toList()
      ..sort((a, b) => a.oneLinerId.compareTo(b.oneLinerId));
    final remoteIds = remoteItems.map((item) => item.oneLinerId).toSet();
    final usedLocalFallback =
        localItems.any((item) => !remoteIds.contains(item.oneLinerId));

    if (!mounted) return;
    setState(() {
      // Keep already visible rows if the user paged while the server request
      // was running; stable IDs keep page boundaries deterministic.
      final visibleCount = _pendingOneLinerOffset > 0
          ? _pendingOneLinerOffset
          : _pageSize;
      _allPendingOneLiners = mergedItems;
      _pendingOneLiners = mergedItems
          .take(visibleCount)
          .toList(growable: false);
      _pendingOneLinerOffset = _pendingOneLiners.length;
      _pendingOneLinersHasMore =
          _pendingOneLinerOffset < _allPendingOneLiners.length;
      _pendingUsingLocalFallback = usedLocalFallback;
      _pendingOneLinersLoading = false;
      _pendingOneLinersLoaded = true;
      _pendingOneLinersError =
          mergedItems.isEmpty && remoteFailed && localItems.isEmpty
              ? 'सर्वर और स्थानीय प्रश्न-सूची दोनों लोड नहीं हो सके। पुनः प्रयास करें।'
              : null;
    });
  }

  void _loadLocalPreviousCandidates() {
    LocalPreviousPaperCandidates.loadForConcept(widget.topic.conceptId).then(
      (items) {
        if (!mounted) return;
        setState(() {
          _localPreviousCandidates = items;
          _localPreviousLoaded = true;
        });
      },
      onError: (Object _) {
        if (!mounted) return;
        setState(() {
          _localPreviousCandidates = const [];
          _localPreviousLoaded = true;
        });
      },
    );
  }

  Future<void> _loadPreviousQuestions({bool reset = false}) async {
    if (_previousLoading) return;
    final offset = reset ? 0 : _previousOffset;
    setState(() {
      _previousLoading = true;
      if (reset) {
        _previousQuestions = const [];
        _localPreviousCandidates = const [];
        _localPreviousLoaded = false;
        _previousOffset = 0;
        _previousLoaded = false;
        _previousHasMore = false;
        _previousError = null;
      }
    });

    if (reset) {
      // Keep local asset loading independent from the verified-history request.
      // A large offline candidate bundle must not hold the tab in a spinner.
      _loadLocalPreviousCandidates();
    }

    try {
      final page = await widget.api.getPreviousYearQuestionPage(
        widget.topic.conceptId,
        subjectId: widget.topic.subject,
        limit: _pageSize,
        offset: offset,
      );
      if (!mounted) return;
      setState(() {
        _previousQuestions =
            reset ? page.items : [..._previousQuestions, ...page.items];
        _previousOffset = offset + page.items.length;
        _previousHasMore = page.pagination.hasMore;
        _previousLoading = false;
        _previousLoaded = true;
        _previousError = null;
      });
    } on ApiException {
      if (!mounted) return;
      setState(() {
        _previousLoading = false;
        _previousLoaded = true;
        _previousError =
            'ऑनलाइन सत्यापित पुराने प्रश्न अभी लोड नहीं हो सके। नीचे उपलब्ध समीक्षा-लंबित स्रोत प्रश्न पढ़े जा सकते हैं।';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _previousLoading = false;
        _previousLoaded = true;
        _previousError =
            'ऑनलाइन सत्यापित पुराने प्रश्न लोड नहीं हो सके। कनेक्शन जाँचकर पुनः प्रयास करें।';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: widget.initialTabIndex == 1 ? 1 : 0,
      child: Scaffold(
        appBar: AppBar(
          title: Text(questionBankHindiLabel(widget.topic.subtopic ?? widget.topic.label)),
          actions: [
            IconButton(
              tooltip: 'प्रश्न ताज़ा करें',
              onPressed: _reload,
              icon: const Icon(Icons.refresh),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.short_text), text: 'एक-पंक्ति प्रश्नोत्तर'),
              Tab(icon: Icon(Icons.history_edu), text: 'पिछले वर्षों के प्रश्न'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildOneLiners(),
            _buildPreviousQuestions(),
          ],
        ),
      ),
    );
  }

  Widget _buildOneLiners() {
    final hasAnyLoaded = _oneLinersLoaded || _pendingOneLinersLoaded;
    final hasAnyItems = _oneLiners.isNotEmpty || _pendingOneLiners.isNotEmpty;
    final hasVerifiedQuestionError = _oneLinersError != null;
    final hasStudyNotesError = _pendingOneLinersError != null;
    if (!hasAnyItems && hasVerifiedQuestionError && hasStudyNotesError) {
      return _QuestionBankMessage(
        icon: Icons.cloud_off_outlined,
        title: 'प्रश्न और अध्ययन नोट्स लोड नहीं हो सके',
        message:
            'सत्यापित प्रश्न सेवा: कनेक्शन जाँचकर पुनः प्रयास करें।\n'
            'अध्ययन नोट्स सेवा: $_pendingOneLinersError',
        actionLabel: 'पुनः प्रयास करें',
        onAction: _reload,
      );
    }
    if (!hasAnyItems && hasVerifiedQuestionError && !_oneLinersLoading) {
      return _QuestionBankMessage(
        icon: Icons.cloud_off_outlined,
        title: 'सत्यापित प्रश्न लोड नहीं हो सके',
        message: 'इंटरनेट कनेक्शन जाँचकर पुनः प्रयास करें।',
        actionLabel: 'पुनः प्रयास करें',
        onAction: _reload,
      );
    }
    if (!hasAnyItems && hasStudyNotesError && !_pendingOneLinersLoading) {
      return _QuestionBankMessage(
        icon: Icons.cloud_off_outlined,
        title: 'अध्ययन नोट्स लोड नहीं हो सके',
        message: _pendingOneLinersError!,
        actionLabel: 'पुनः प्रयास करें',
        onAction: _reload,
      );
    }
    if (!hasAnyItems && (_oneLinersLoading || _pendingOneLinersLoading)) {
      return const Center(child: CircularProgressIndicator());
    }
    if (hasAnyLoaded && !hasAnyItems &&
        _oneLinersLoaded && _pendingOneLinersLoaded &&
        _oneLinersError == null && _pendingOneLinersError == null) {
      return const _QuestionBankMessage(
        icon: Icons.sticky_note_2_outlined,
        title: 'अभी कोई एक-पंक्ति प्रश्न उपलब्ध नहीं है',
        message: 'इस उप-विषय में अभी अध्ययन प्रश्नोत्तर उपलब्ध नहीं हैं।',
      );
    }
    return Column(
      children: [
        if (_oneLiners.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${_oneLiners.length} सत्यापित प्रश्न',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        if (_pendingOneLiners.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'अध्ययन नोट्स',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
        if (_pendingUsingLocalFallback)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'ये अध्ययन नोट्स हैं; इन्हें स्वतंत्र रूप से सत्यापित परीक्षा-प्रश्न या आधिकारिक Previous Exam प्रश्न न समझें।',
              ),
            ),
          ),
        if (_pendingOneLiners.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'नीचे दिए गए अध्ययन नोट्स पढ़ने के लिए उपलब्ध हैं। इन्हें VERIFIED प्रश्न या PYQ न समझें; आधिकारिक Previous Exam प्रश्न और उत्तर अलग टैब में हैं।',
              ),
            ),
          ),
        if (_oneLinersError != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(_oneLinersError!),
          ),
        if (_pendingOneLinersError != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(_pendingOneLinersError!),
          ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _oneLiners.length + _pendingOneLiners.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = index < _oneLiners.length
                  ? _oneLiners[index]
                  : _pendingOneLiners[index - _oneLiners.length];
              final isPending = item.verificationStatus != 'VERIFIED';
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isPending
                            ? 'अध्ययन नोट्स'
                            : 'सत्यापित प्रश्न',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isPending
                                  ? Theme.of(context).colorScheme.secondary
                                  : Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'प्रश्न ${index + 1}. ${item.questionText}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text('उत्तर: ${item.answerText}'),
                      const SizedBox(height: 8),
                      Text(
                        isPending
                            ? 'स्रोत-संदर्भ: ${item.sourceEvidence}'
                            : 'सत्यापित स्रोत-साक्ष्य: ${item.sourceEvidence}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      if (item.sourceUrl != null) ...[
                        const SizedBox(height: 4),
                        SelectableText(
                          'स्रोत: ${item.sourceUrl}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (_oneLinersHasMore || _oneLinersLoading)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: _oneLinersLoading
                ? const CircularProgressIndicator()
                : OutlinedButton.icon(
                    onPressed: () => _loadOneLiners(),
                    icon: const Icon(Icons.expand_more),
                    label: const Text('और सत्यापित प्रश्न देखें'),
                  ),
          ),
        if (_pendingOneLinersHasMore || _pendingOneLinersLoading)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: _pendingOneLinersLoading
                ? const CircularProgressIndicator()
                : OutlinedButton.icon(
                    onPressed: () => _loadPendingOneLiners(),
                    icon: const Icon(Icons.expand_more),
                    label: const Text('और अध्ययन नोट्स देखें'),
                  ),
          ),
      ],
    );
  }

  Widget _buildPreviousPaperEmptyState() {
    final errorText = _previousError == null ? '' : '\n\n${_previousError!}';
    return _QuestionBankMessage(
      icon: Icons.history_edu_outlined,
      title: 'अभी इस उप-विषय के पुराने प्रश्न टेक्स्ट में उपलब्ध नहीं हैं',
      message:
          'इस उप-विषय के पुराने प्रश्न तभी दिखेंगे जब मूल पेपर से प्रश्न और सभी विकल्प निकाले जाएँ, परीक्षा/वर्ष/पेपर/पारी/प्रश्न क्रमांक दर्ज हों, सही विषय-उपविषय से मिलान हो और उत्तर-कुंजी की जाँच पूरी हो। ऐप में पूरे पेपर के सीधे लिंक विकल्प के रूप में नहीं दिखाए जाते.$errorText',
      actionLabel: _previousError == null ? null : 'प्रश्न फिर लोड करें',
      onAction:
          _previousError == null ? null : () => _loadPreviousQuestions(reset: true),
    );
  }

  Widget _buildPreviousQuestions() {
    final candidates = _localPreviousCandidates;
    final verified = _previousQuestions;
    if (!_localPreviousLoaded && !_previousLoaded && _previousLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (candidates.isEmpty && verified.isEmpty) {
      if (_previousError != null || _previousLoaded) {
        return _buildPreviousPaperEmptyState();
      }
      if (_previousLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      return _buildPreviousPaperEmptyState();
    }

    return Column(
      children: [
        if (candidates.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${candidates.length} स्रोत-आधारित पुराने प्रश्न • समीक्षा लंबित',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                candidates.any((item) => item.answerKeyStatus.contains('OFFICIAL_FINAL_ANSWER_KEY')) &&
                        candidates.any((item) => !item.answerKeyStatus.contains('OFFICIAL_FINAL_ANSWER_KEY'))
                    ? 'इन प्रश्नों में कुछ की आधिकारिक अंतिम उत्तर-कुंजी उपलब्ध है और कुछ की केवल मॉडल-कुंजी। सभी प्रश्नों की हिंदी transcription, विकल्प, व्याख्या और विषय-मैपिंग की स्वतंत्र जाँच बाकी है। इन्हें अभी VERIFIED या टेस्ट/क्विज़ के लिए पात्र न मानें।'
                    : candidates.every((item) => item.answerKeyStatus.contains('OFFICIAL_FINAL_ANSWER_KEY'))
                        ? 'इन प्रश्नों के उत्तर RPSC की आधिकारिक अंतिम उत्तर-कुंजी से लिए गए हैं। प्रश्न-पाठ, विकल्प, हिंदी व्याख्या और विषय-मैपिंग की स्वतंत्र जाँच अभी बाकी है; इन्हें VERIFIED या टेस्ट/क्विज़ के लिए पात्र न मानें।'
                        : 'ये प्रश्न मूल प्रश्नपत्रों से निकाले गए हैं और संबंधित विषय-उपविषय से जोड़े गए हैं। फिलहाल उत्तर RPSC मॉडल-कुंजी पर आधारित हैं; अंतिम कुंजी और अन्य सामग्री की जाँच बाकी है। इन्हें VERIFIED या टेस्ट/क्विज़ के लिए पात्र न मानें।',
              ),
            ),
          ),
        ],
        if (verified.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${verified.length} सत्यापित पुराने प्रश्न',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
        if (_previousError != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              _previousError!,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: candidates.length + verified.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              if (index < candidates.length) {
                return _buildReviewPendingPreviousQuestion(candidates[index]);
              }
              final item = verified[index - candidates.length];
              final shiftText = item.examShift == null || item.examShift!.isEmpty
                  ? ''
                  : ' • पारी ${item.examShift}';
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${item.examName} • ${item.examYear}$shiftText • प्रश्न ${item.examQuestionNumber}',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 12),
                      Text(item.stem, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      for (final option in item.options)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 28,
                                child: Text(
                                  '${option.key}.',
                                  style: TextStyle(
                                    fontWeight: option.key.toUpperCase() ==
                                            item.correctOptionKey.toUpperCase()
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                              Expanded(child: Text(option.text)),
                            ],
                          ),
                        ),
                      const Divider(height: 24),
                      Text(
                        'सत्यापित उत्तर: ${item.correctOptionKey}. ${item.correctOptionText}',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(item.explanation, style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 8),
                      Text(
                        'सत्यापित बार पूछे जाने की संख्या: ${item.verifiedAppearanceCount}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      SelectableText(
                        'आधिकारिक प्रश्नपत्र: ${item.sourceUrl}\n'
                        'आधिकारिक उत्तर-कुंजी: ${item.answerKeySourceUrl}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (_previousHasMore || _previousLoading)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: _previousLoading
                ? const CircularProgressIndicator()
                : OutlinedButton.icon(
                    onPressed: () => _loadPreviousQuestions(),
                    icon: const Icon(Icons.expand_more),
                    label: const Text('और सत्यापित पुराने प्रश्न देखें'),
                  ),
          ),
      ],
    );
  }

  Widget _buildReviewPendingPreviousQuestion(
    LocalPreviousPaperCandidate item,
  ) {
    final answerOption = item.modelKeyOptionText;
    final hasOfficialFinalKey =
        item.answerKeyStatus.contains('OFFICIAL_FINAL_ANSWER_KEY');
    final hasFinalKeyAvailablePending =
        item.answerKeyStatus.contains('FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING');
    final answerMessage = hasOfficialFinalKey
        ? 'RPSC की आधिकारिक अंतिम उत्तर-कुंजी के अनुसार सही उत्तर: विकल्प ${item.modelKeyOptionNumber}. $answerOption'
        : hasFinalKeyAvailablePending
            ? item.modelKeyOptionNumber > 0
                ? 'RPSC की अंतिम उत्तर-कुंजी उपलब्ध है; इस प्रश्न का विकल्प-मिलान लंबित है। संभावित उत्तर: विकल्प ${item.modelKeyOptionNumber}. $answerOption'
                : 'RPSC की अंतिम उत्तर-कुंजी उपलब्ध है; मूल पुस्तिका के चार विकल्पों से इसका मिलान लंबित है। अभी कोई उत्तर विकल्प नहीं दिखाया गया है।'
            : 'RPSC मॉडल उत्तर-कुंजी के अनुसार अस्थायी उत्तर: विकल्प ${item.modelKeyOptionNumber}. $answerOption';
    final hasRawOcrBlock = item.answerReviewFlag.contains('RAW_OCR_BLOCK');
    return Card(
      key: ValueKey('pyq-candidate-${item.candidateId}'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'समीक्षा लंबित • ${item.examName}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            ),
            const SizedBox(height: 5),
            Text(
              '${item.paperName} • ${item.examDate} • प्रश्न ${item.questionNumber} • PDF पृष्ठ ${item.pdfPage}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            if (item.conceptId.isEmpty) ...[
              const SizedBox(height: 6),
              Text(
                'विषय-उपविषय की स्थायी मैपिंग की समीक्षा बाकी है। यह प्रश्न केवल स्थानीय समीक्षा समूह में दिखाया गया है।',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            Text(
              item.questionTextHindi,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (item.questionImageAsset != null &&
                item.questionImageAsset!.isNotEmpty) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  item.questionImageAsset!,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.medium,
                  errorBuilder: (context, error, stackTrace) => Text(
                    'प्रश्न का मानचित्र उपलब्ध नहीं हो पाया।',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ),
            ],
            if (item.originalQuestionTextEnglish != null) ...[
              const SizedBox(height: 8),
              Text(
                hasRawOcrBlock
                    ? 'मूल स्रोत OCR पाठ: ${item.originalQuestionTextEnglish}'
                    : 'मूल अंग्रेज़ी प्रश्न: ${item.originalQuestionTextEnglish}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (hasRawOcrBlock) ...[
              const SizedBox(height: 6),
              Text(
                'यह OCR-आधारित स्रोत-पाठ है। चार विकल्पों का अलग-अलग विभाजन, हिंदी प्रतिलेखन और अंतिम-कुंजी का विकल्प-मिलान अभी बाकी है।',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 10),
            for (final option in item.optionsHindi)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${option.key}. ${option.text}'),
                    if (option.originalEnglishText != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 18, top: 2),
                        child: Text(
                          'मूल विकल्प: ${option.originalEnglishText}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                  ],
                ),
              ),
            const Divider(height: 24),
            Text(
              answerMessage,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (item.answerReviewFlag.isNotEmpty) ...[
              const SizedBox(height: 5),
              Text(
                'समीक्षा टिप्पणी: ${item.answerReviewFlag}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (item.answerInHindi.isNotEmpty) ...[
              const SizedBox(height: 5),
              Text(
                'उत्तर: ${item.answerInHindi}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (item.explanationHindi != null &&
                item.explanationHindi!.isNotEmpty) ...[
              const SizedBox(height: 5),
              Text(
                'व्याख्या: ${item.explanationHindi!}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (item.explanationHindi == null ||
                item.explanationHindi!.isEmpty) ...[
              const SizedBox(height: 5),
              Text(
                'हिंदी व्याख्या उपलब्ध नहीं है; विषय-विशेषज्ञ द्वारा व्याख्या लिखना और जाँचना बाकी है।',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 8),
            Text(
              hasOfficialFinalKey
                  ? '${item.answerKeyLabel}. प्रश्न, व्याख्या और विषय-मैपिंग की स्वतंत्र समीक्षा बाकी।'
                  : '${item.answerKeyLabel}. अंतिम उत्तर-कुंजी की पुष्टि बाकी।',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 4),
            SelectableText(
              'स्रोत: ${item.sourceReference}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

}

class _QuestionBankMessage extends StatelessWidget {
  const _QuestionBankMessage({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(height: 12),
            Text(title, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}


class PreviousExamSubjectsScreen extends StatefulWidget {
  const PreviousExamSubjectsScreen({
    super.key,
    required this.api,
    required this.subjects,
  });

  final AiCompApiClient api;
  final List<QuestionBankSubject> subjects;

  @override
  State<PreviousExamSubjectsScreen> createState() =>
      _PreviousExamSubjectsScreenState();
}

class _PreviousExamSubjectsScreenState extends State<PreviousExamSubjectsScreen> {
  late List<QuestionBankSubject> _subjects;
  bool _localSubjectsLoaded = false;

  @override
  void initState() {
    super.initState();
    _subjects = List<QuestionBankSubject>.of(widget.subjects);
    _loadLocalCandidateSubjects();
  }

  Future<void> _loadLocalCandidateSubjects() async {
    try {
      final candidates = await LocalPreviousPaperCandidates.loadAll();
      String displayKey(String value) =>
          questionBankHindiLabel(value).trim().toLowerCase();

      final merged = <String, QuestionBankSubject>{};
      for (final subject in _subjects) {
        merged.putIfAbsent(
          displayKey(subject.subjectLabel),
          () => subject,
        );
      }
      final localConceptsBySubject = <String, Set<String>>{};

      for (final item in candidates) {
        final topicLookupId = item.topicLookupId;
        if (topicLookupId.isNotEmpty) {
          localConceptsBySubject
              .putIfAbsent(item.subject, () => <String>{})
              .add(topicLookupId);
        }
        for (final related in item.relatedTopics) {
          localConceptsBySubject
              .putIfAbsent(related.subject, () => <String>{})
              .add(related.conceptId);
        }
      }

      for (final entry in localConceptsBySubject.entries) {
        final key = displayKey(entry.key);
        final existing = merged[key];
        final localCount = entry.value.length;
        if (existing == null) {
          merged[key] = QuestionBankSubject(
            subjectId: entry.key,
            subjectLabel: questionBankHindiLabel(entry.key),
            conceptCount: localCount,
          );
        } else if (localCount > existing.conceptCount) {
          merged[key] = QuestionBankSubject(
            subjectId: existing.subjectId,
            subjectLabel: existing.subjectLabel,
            conceptCount: localCount,
          );
        }
      }

      if (!mounted) return;
      setState(() {
        _subjects = merged.values.toList(growable: false);
        _localSubjectsLoaded = true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _localSubjectsLoaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Previous Exam Papers')),
      body: _subjects.isEmpty
          ? Center(
              child: Text(
                _localSubjectsLoaded
                    ? 'अभी कोई विषय उपलब्ध नहीं है। कनेक्शन ताज़ा करके फिर प्रयास करें।'
                    : 'पुराने प्रश्नों के विषय लोड हो रहे हैं…',
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _subjects.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final subject = _subjects[index];
                return Card(
                  elevation: 0,
                  child: ListTile(
                    key: ValueKey('previous-exam-subject-${subject.subjectId}'),
                    leading: const CircleAvatar(
                      child: Icon(Icons.history_edu_rounded),
                    ),
                    title: Text(questionBankHindiLabel(subject.subjectLabel)),
                    subtitle: Text(
                      '${subject.conceptCount} विषय • स्रोत-आधारित पुराने प्रश्न',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => QuestionBankScreen(
                          api: widget.api,
                          subjectId: subject.subjectId,
                          previousPapersOnly: true,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
