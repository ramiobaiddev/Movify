import 'package:flutter_test/flutter_test.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

CardDisplayModel _card(int id, ContentType type, {String title = 'A'}) =>
    CardDisplayModel(id: id, title: title, posterPath: '/p', contentType: type);

void main() {
  test('same id and type is the same title', () {
    expect(_card(1, ContentType.movies), _card(1, ContentType.movies, title: 'B'));
    expect(_card(1, ContentType.movies).hashCode, _card(1, ContentType.movies).hashCode);
  });

  test('same id with another type is a different title', () {
    expect(_card(1, ContentType.movies), isNot(_card(1, ContentType.series)));
  });
}
