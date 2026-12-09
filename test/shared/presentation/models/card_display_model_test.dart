import 'package:flutter_test/flutter_test.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

CardDisplayModel _card(
  int id,
  ContentType type, {
  double? rating,
}) => CardDisplayModel(
  id: id,
  title: 'A',
  posterPath: '/p',
  rating: rating,
  contentType: type,
);

void main() {
  test('cardKey ignores fields that change between requests', () {
    expect(
      cardKey(_card(1, ContentType.movies, rating: 5)),
      cardKey(_card(1, ContentType.movies, rating: 6)),
    );
  });

  test('cardKey separates a movie and a series with the same id', () {
    expect(
      cardKey(_card(1, ContentType.movies)),
      isNot(cardKey(_card(1, ContentType.series))),
    );
  });

  test('cards with different ratings are not equal', () {
    expect(
      _card(1, ContentType.movies, rating: 5),
      isNot(_card(1, ContentType.movies, rating: 6)),
    );
  });
}
