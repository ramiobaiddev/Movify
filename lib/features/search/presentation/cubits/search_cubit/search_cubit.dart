import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/analytics/app_analytics.dart';
import 'package:movify/core/paging/paged_cubit.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/search/domain/entities/search_history_entity.dart';
import 'package:movify/features/search/domain/repo/search_history.dart';
import 'package:movify/features/search/domain/repo/search_repo.dart';
import 'package:movify/features/search/presentation/cubits/search_cubit/search_state.dart';
import 'package:movify/features/search/presentation/models/search_tab.dart';
import 'package:movify/shared/domain/entites/keyword.dart';
import 'package:movify/shared/domain/entites/person_item.dart';
import 'package:movify/shared/presentation/models/card_display_mappers.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({
    required SearchRepo searchRepo,
    required SearchHistoryRepo historyRepo,
    AppAnalytics? analytics,
  }) : _searchRepo = searchRepo,
       _historyRepo = historyRepo,
       _analytics = analytics,
       super(const SearchInitial()) {
    loadHistory();
  }

  final SearchRepo _searchRepo;
  final SearchHistoryRepo _historyRepo;
  final AppAnalytics? _analytics;
  Timer? _debounceTimer;

  /// Last term reported, so switching tabs or retyping the same words does not
  /// count as a new search.
  String _lastLoggedTerm = '';
  SearchTab _currentTab = SearchTab.moviesAndSeries;
  String _query = '';

  /// Last movies or series tab the user picked. Keyword results open See all
  /// in this kind.
  ContentType _mediaKind = ContentType.movies;

  void onQueryChanged(String newQuery) {
    _debounceTimer?.cancel();
    _query = newQuery.trim();
    if (_query.isEmpty) {
      _lastLoggedTerm = '';
      _closeActiveLists();
      loadHistory();
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 350), _triggerSearch);
  }

  void onTabChanged(SearchTab newTab) {
    if (newTab == _currentTab) {
      return;
    }
    _currentTab = newTab;
    switch (newTab) {
      case SearchTab.movies:
        _mediaKind = ContentType.movies;
      case SearchTab.series:
        _mediaKind = ContentType.series;
      case SearchTab.moviesAndSeries || SearchTab.people || SearchTab.keywords:
        break;
    }
    _debounceTimer?.cancel();
    if (_query.isNotEmpty) {
      _triggerSearch();
    }
  }

  void _triggerSearch() {
    final current = state is SearchActive ? state as SearchActive : null;
    final query = _query;
    final tab = _currentTab;

    if (query.length >= 2 && query != _lastLoggedTerm) {
      _lastLoggedTerm = query;
      _analytics?.logSearch(term: query, tab: tab.name);
    }

    // Keep-previous-data: reuse the active PagedCubit when the new tab uses
    // the same list type so existing results stay visible while loading.
    if (current != null) {
      final reused = switch (tab) {
        SearchTab.moviesAndSeries ||
        SearchTab.movies ||
        SearchTab.series when current.mediaList != null => () {
          current.mediaList!.replaceFetcher(_mediaFetcher(tab, query));
          emit(
            SearchActive(
              query: query,
              tab: tab,
              revision: current.revision,
              mediaKind: _mediaKind,
              mediaList: current.mediaList,
            ),
          );
          return true;
        }(),
        SearchTab.people when current.peopleList != null => () {
          current.peopleList!.replaceFetcher(
            (page) => _searchRepo.searchPeople(query: query, page: page),
          );
          emit(
            SearchActive(
              query: query,
              tab: tab,
              revision: current.revision,
              mediaKind: _mediaKind,
              peopleList: current.peopleList,
            ),
          );
          return true;
        }(),
        SearchTab.keywords when current.keywordList != null => () {
          current.keywordList!.replaceFetcher(
            (page) => _searchRepo.searchKeywords(query: query, page: page),
          );
          emit(
            SearchActive(
              query: query,
              tab: tab,
              revision: current.revision,
              mediaKind: _mediaKind,
              keywordList: current.keywordList,
            ),
          );
          return true;
        }(),
        _ => false,
      };
      if (reused) {
        return;
      }
    }

    _closeActiveLists();
    final revision = current != null ? current.revision + 1 : 1;

    emit(switch (tab) {
      SearchTab.moviesAndSeries ||
      SearchTab.movies ||
      SearchTab.series => SearchActive(
        query: query,
        tab: tab,
        revision: revision,
        mediaKind: _mediaKind,
        mediaList: PagedCubit<CardDisplayModel>(
          _mediaFetcher(tab, query),
          keyOf: cardKey,
        )..load(),
      ),
      SearchTab.people => SearchActive(
        query: query,
        tab: tab,
        revision: revision,
        mediaKind: _mediaKind,
        peopleList: PagedCubit<PersonItem>(
          (page) => _searchRepo.searchPeople(query: query, page: page),
        )..load(),
      ),
      SearchTab.keywords => SearchActive(
        query: query,
        tab: tab,
        revision: revision,
        mediaKind: _mediaKind,
        keywordList: PagedCubit<Keyword>(
          (page) => _searchRepo.searchKeywords(query: query, page: page),
        )..load(),
      ),
    });
  }

  PageFetcher<CardDisplayModel> _mediaFetcher(SearchTab tab, String query) =>
      (page) async {
        final result = switch (tab) {
          SearchTab.movies => await _searchRepo.searchMovies(
            query: query,
            page: page,
          ),
          SearchTab.series => await _searchRepo.searchSeries(
            query: query,
            page: page,
          ),
          _ => await _searchRepo.searchMulti(query: query, page: page),
        };
        return result.map((p) => p.map((m) => m.toCardDisplay()));
      };

  void _closeActiveLists() {
    final currentState = state;
    if (currentState is SearchActive) {
      currentState.mediaList?.close();
      currentState.peopleList?.close();
      currentState.keywordList?.close();
    }
  }

  Future<void> loadHistory() async {
    try {
      final items = await _historyRepo.getSearchHistory();
      if (!isClosed) {
        emit(SearchHistoryLoaded(history: items));
      }
    } catch (_) {}
  }

  Future<void> addToHistory(SearchHistoryEntity item) async {
    try {
      await _historyRepo.addToSearchHistory(item);
      if (state is SearchHistoryLoaded) {
        await loadHistory();
      }
    } catch (_) {}
  }

  Future<void> deleteFromHistory(int id, ContentType type) async {
    try {
      await _historyRepo.deleteFromSearchHistory(id, type);
      await loadHistory();
    } catch (_) {}
  }

  Future<void> clearHistory() async {
    try {
      await _historyRepo.clearSearchHistory();
      if (!isClosed) {
        emit(const SearchHistoryLoaded(history: []));
      }
    } catch (_) {}
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    _closeActiveLists();
    return super.close();
  }
}
