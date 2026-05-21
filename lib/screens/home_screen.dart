import 'package:flutter/material.dart';

import '../models/word_model.dart';
import '../theme/ancient_theme.dart';
import '../services/library_repository.dart';
import '../widgets/home_empty_state.dart';
import '../widgets/home_summary_card.dart';
import '../widgets/search_bar.dart';
import '../widgets/word_card.dart';
import 'add_word_screen.dart';
import 'worddetailscreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final LibraryRepository _libraryRepository = LibraryRepository.instance;

  List<WordModel> _allWords = [];
  List<WordModel> _filteredWords = [];
  List<WordModel> _apiSearchResults = [];
  bool _isLoading = true;
  bool _isSearching = false;
  String _activeFilter = 'All';

  List<String> get _availableFilters {
    final partsOfSpeech = _allWords
        .map((word) => word.partOfSpeech?.trim())
        .whereType<String>()
        .where((value) => value.isNotEmpty)
        .toSet()
        .toList()
      ..sort();
    return ['All', ...partsOfSpeech];
  }

  @override
  void initState() {
    super.initState();
    _loadWords();
    _searchController.addListener(_handleSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_handleSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _openAddWordScreen() async {
    final created = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddWordScreen(),
      ),
    );

    if (created == true && mounted) {
      await _loadWords();
    }
  }

  Future<void> _loadWords() async {
    try {
      setState(() => _isLoading = true);

      final words = await _libraryRepository.getAllWords();

      if (!mounted) return;

      setState(() {
        _allWords = words;
        if (!_availableFilters.contains(_activeFilter)) {
          _activeFilter = 'All';
        }
        _applyFilters();
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      _showMessage('Error loading words: $e');
    }
  }

  void _applyFilters() {
    final query = _searchController.text.toLowerCase().trim();

    final localResults = _allWords.where((word) {
      final matchesQuery = query.isEmpty ||
          word.word.toLowerCase().contains(query) ||
          word.definition.toLowerCase().contains(query) ||
          (word.etymology?.toLowerCase().contains(query) ?? false);

      final matchesFilter =
          _activeFilter == 'All' || word.partOfSpeech == _activeFilter;

      return matchesQuery && matchesFilter;
    }).toList();

    if (_apiSearchResults.isNotEmpty) {
      final apiIds = _apiSearchResults.map((w) => w.id).toSet();
      final combined = <WordModel>[
        ...localResults.where((w) => !apiIds.contains(w.id)),
        ..._apiSearchResults,
      ];
      _filteredWords = combined;
    } else {
      _filteredWords = localResults;
    }
  }

  void _handleSearchChanged() {
    if (!mounted) return;
    final query = _searchController.text.trim();
    if (query.length >= 2) {
      _searchFromApi(query);
    } else {
      setState(() {
        _apiSearchResults = [];
        _applyFilters();
      });
    }
  }

  Future<void> _searchFromApi(String query) async {
    setState(() => _isSearching = true);
    try {
      final results = await _libraryRepository.searchWordsApi(query);
      if (!mounted) return;
      setState(() {
        _apiSearchResults = results;
        _isSearching = false;
        _applyFilters();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _apiSearchResults = [];
        _isSearching = false;
        _applyFilters();
      });
    }
  }

  Future<void> _refreshWords() async {
    await _loadWords();
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _apiSearchResults = [];
      _isSearching = false;
      _applyFilters();
    });
  }

  void _setFilter(String filter) {
    setState(() {
      _activeFilter = filter;
      _applyFilters();
    });
  }

  int get _wordCount => _allWords.length;

  int get _withEtymologyCount => _allWords
      .where((word) => (word.etymology ?? '').trim().isNotEmpty)
      .length;

  int get _withExamplesCount =>
      _allWords.where((word) => (word.examples ?? const []).isNotEmpty).length;

  @override
  Widget build(BuildContext context) {
    final filters = _availableFilters;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dictionary: Words of wonder'),
      ),
body: buildParchmentBackground(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: _refreshWords,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context)
                                .colorScheme
                                .primary
                                .withValues(alpha: 0.14),
                            Theme.of(
                              context,
                            ).colorScheme.secondary.withValues(alpha: 0.14),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explore words and their meanings',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Search definitions.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 18),
                          CustomSearchBar(
                            controller: _searchController,
                            onChanged: (_) => _handleSearchChanged(),
                            onClear: _clearSearch,
                            hintText: 'Search words, and definitions',
                            isLoading: _isSearching,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isVeryNarrow = constraints.maxWidth < 560;
                        final isNarrow = constraints.maxWidth < 720;
                        final cardWidth = isVeryNarrow
                            ? constraints.maxWidth
                            : isNarrow
                                ? (constraints.maxWidth - 12) / 2
                                : (constraints.maxWidth - 24) / 3;

                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            SizedBox(
                              width: cardWidth,
                              child: HomeSummaryCard(
                                label: 'Entries',
                                value: _wordCount.toString(),
                                icon: Icons.menu_book_rounded,
                              ),
                            ),
                            SizedBox(
                              width: cardWidth,
                              child: HomeSummaryCard(
                                label: 'With Etymology',
                                value: _withEtymologyCount.toString(),
                                icon: Icons.history_edu_rounded,
                              ),
                            ),
                            SizedBox(
                              width: cardWidth,
                              child: HomeSummaryCard(
                                label: 'Examples',
                                value: _withExamplesCount.toString(),
                                icon: Icons.format_quote_rounded,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final filter = filters[index];
                          final isSelected = filter == _activeFilter;
                          return ChoiceChip(
                            label: Text(filter),
                            selected: isSelected,
                            onSelected: (_) => _setFilter(filter),
                          );
                        },
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemCount: filters.length,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text(
                          'Results',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                        const Spacer(),
                        Text(
                          '${_filteredWords.length} shown',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap an entry to open full details.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    if (_filteredWords.isEmpty)
                      HomeEmptyState(
                        title: 'No words matched',
                        message:
                            'Try a different search term or switch the part-of-speech filter.',
                        onReset: (_searchController.text.isNotEmpty ||
                                _activeFilter != 'All')
                            ? () {
                                setState(() {
                                  _activeFilter = 'All';
                                  _searchController.clear();
                                  _applyFilters();
                                });
                              }
                            : null,
                      )
                    else
                      ..._filteredWords.map(
                        (word) => WordCard(
                          word: word,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => WordDetailScreen(word: word),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openAddWordScreen,
          icon: const Icon(Icons.add),
          label: const Text('Add Word'),
        ),
    );
  }
}
