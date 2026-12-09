import 'package:hive/hive.dart';
import 'package:movify/core/storage/hive/hive_box_names.dart';
import 'package:movify/features/favorite/data/models/favorite_model.dart';
import 'package:movify/features/search/data/models/search_history_model.dart';

class HiveService {
  static Box<SearchHistoryModel>? _searchHistoryBox;
  static Box<FavoriteModel>? _newFavoriteBox;
  static Box<dynamic>? _metaDataBox;
  static Box<dynamic>? _viewingHistoryBox;
  static Box<dynamic>? _remindersBox;
  static Future<Box<SearchHistoryModel>> getSearchHistoryBox() async {
    if (_searchHistoryBox != null && _searchHistoryBox!.isOpen) {
      return _searchHistoryBox!;
    }

    if (!Hive.isBoxOpen(HiveBoxNames.searchHistoryBox)) {
      _searchHistoryBox = await Hive.openBox<SearchHistoryModel>(
        HiveBoxNames.searchHistoryBox,
      );
    } else {
      _searchHistoryBox = Hive.box<SearchHistoryModel>(
        HiveBoxNames.searchHistoryBox,
      );
    }

    return _searchHistoryBox!;
  }

  static Future<Box<FavoriteModel>> getNewFavoriteBox() async {
    if (_newFavoriteBox != null && _newFavoriteBox!.isOpen) {
      return _newFavoriteBox!;
    }

    if (!Hive.isBoxOpen(HiveBoxNames.newFavoriteBox)) {
      _newFavoriteBox = await Hive.openBox<FavoriteModel>(
        HiveBoxNames.newFavoriteBox,
      );
    } else {
      _newFavoriteBox = Hive.box<FavoriteModel>(HiveBoxNames.newFavoriteBox);
    }

    return _newFavoriteBox!;
  }

  static Future<Box<dynamic>> getMetaDataBox() async {
    if (_metaDataBox != null && _metaDataBox!.isOpen) {
      return _metaDataBox!;
    }

    if (!Hive.isBoxOpen(HiveBoxNames.metaBox)) {
      _metaDataBox = await Hive.openBox<dynamic>(HiveBoxNames.metaBox);
    } else {
      _metaDataBox = Hive.box<dynamic>(HiveBoxNames.metaBox);
    }

    return _metaDataBox!;
  }

  static Future<Box<dynamic>> getViewingHistoryBox() async {
    if (_viewingHistoryBox != null && _viewingHistoryBox!.isOpen) {
      return _viewingHistoryBox!;
    }

    if (!Hive.isBoxOpen(HiveBoxNames.viewingHistoryBox)) {
      _viewingHistoryBox = await Hive.openBox<dynamic>(
        HiveBoxNames.viewingHistoryBox,
      );
    } else {
      _viewingHistoryBox = Hive.box<dynamic>(HiveBoxNames.viewingHistoryBox);
    }

    return _viewingHistoryBox!;
  }

  static Future<Box<dynamic>> getRemindersBox() async {
    if (_remindersBox != null && _remindersBox!.isOpen) {
      return _remindersBox!;
    }

    if (!Hive.isBoxOpen(HiveBoxNames.remindersBox)) {
      _remindersBox = await Hive.openBox<dynamic>(HiveBoxNames.remindersBox);
    } else {
      _remindersBox = Hive.box<dynamic>(HiveBoxNames.remindersBox);
    }

    return _remindersBox!;
  }
}
