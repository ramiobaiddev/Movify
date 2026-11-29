import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';

/// Stored as a plain map, so the Hive box needs no generated adapter.
extension ViewedTitleToMap on ViewedTitle {
  Map<String, Object?> toMap({required int viewedAt}) => {
    'id': id,
    'type': contentType.name,
    'title': title,
    'poster': posterPath,
    'backdrop': backdropPath,
    'rating': rating,
    'date': date,
    'viewedAt': viewedAt,
  };
}

/// Timestamp used to order entries newest-first; defaults to `0` for legacy
/// entries saved without one.
int viewedAtFromMap(Object? raw) =>
    raw is Map && raw['viewedAt'] is num ? (raw['viewedAt'] as num).toInt() : 0;

/// Null when the map is not a valid entry, so one bad record never breaks
/// the list.
ViewedTitle? viewedTitleFromMap(Object? raw) {
  if (raw is! Map) {
    return null;
  }

  final id = raw['id'];
  final title = raw['title'];
  final poster = raw['poster'];
  final type = ContentType.values.asNameMap()[raw['type']];
  if (id is! int || title is! String || poster is! String || type == null) {
    return null;
  }

  final rating = raw['rating'];
  final backdrop = raw['backdrop'];
  final date = raw['date'];

  return ViewedTitle(
    id: id,
    contentType: type,
    title: title,
    posterPath: poster,
    backdropPath: backdrop is String ? backdrop : null,
    rating: rating is num ? rating.toDouble() : null,
    date: date is String ? date : null,
  );
}
