import 'package:equatable/equatable.dart';

/// A series the user saved, with what a reminder for it needs.
class FavoriteSeries extends Equatable {
  const FavoriteSeries({
    required this.id,
    required this.title,
    required this.posterPath,
    this.backdropPath,
  });

  final int id;
  final String title;
  final String posterPath;
  final String? backdropPath;

  @override
  List<Object?> get props => [id, title, posterPath, backdropPath];
}
