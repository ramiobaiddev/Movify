import 'package:equatable/equatable.dart';
import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';

class ViewingHistoryState extends Equatable {
  const ViewingHistoryState({this.items = const []});

  /// Newest first.
  final List<ViewedTitle> items;

  @override
  List<Object?> get props => [items];
}
