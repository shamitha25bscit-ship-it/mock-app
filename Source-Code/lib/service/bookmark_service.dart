import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firestore_service.dart';

class BookmarkService extends ChangeNotifier {
  BookmarkService._();

  static final BookmarkService instance = BookmarkService._();

  static const String _storageKey = 'introva_bookmarked_topics_v1';

  final Set<String> _bookmarks = {};
  bool _loaded = false;

  Set<String> get bookmarks => Set.unmodifiable(_bookmarks);

  bool isBookmarked(String topicTitle) => _bookmarks.contains(topicTitle);

  Future<void> ensureLoaded() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_storageKey) ?? const [];
    _bookmarks
      ..clear()
      ..addAll(saved);
    _loaded = true;
    notifyListeners();
  }

  Future<void> toggle(String topicTitle) async {
    await ensureLoaded();
    if (_bookmarks.contains(topicTitle)) {
      _bookmarks.remove(topicTitle);
    } else {
      _bookmarks.add(topicTitle);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, _bookmarks.toList());
    await FirestoreService.instance.saveBookmarkedTopics(_bookmarks);
  }

  @visibleForTesting
  void resetForTest() {
    _bookmarks.clear();
    _loaded = false;
  }
}
