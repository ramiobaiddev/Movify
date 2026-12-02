// shared/data/cache/in_memory_cache.dart
class InMemoryCache<T> {
  final Duration duration;
  final int maxEntries;
  final Map<String, _CacheEntry<T>> _store = {};

  InMemoryCache({required this.duration, this.maxEntries = 40});

  T? get(String key) {
    final entry = _store[key];
    if (entry == null) {
      return null;
    }
    if (DateTime.now().difference(entry.cachedAt) > duration) {
      _store.remove(key);
      return null;
    }
    // Refresh insertion order for simple LRU eviction.
    _store.remove(key);
    _store[key] = entry;
    return entry.data;
  }

  void set(String key, T value) {
    clearExpired();
    _store.remove(key);
    while (_store.length >= maxEntries) {
      _store.remove(_store.keys.first);
    }
    _store[key] = _CacheEntry(data: value, cachedAt: DateTime.now());
  }

  void remove(String key) => _store.remove(key);
  void clear() => _store.clear();
  void clearExpired() {
    _store.removeWhere(
      (_, e) => DateTime.now().difference(e.cachedAt) > duration,
    );
  }
}

class _CacheEntry<T> {
  final T data;
  final DateTime cachedAt;
  _CacheEntry({required this.data, required this.cachedAt});
}
