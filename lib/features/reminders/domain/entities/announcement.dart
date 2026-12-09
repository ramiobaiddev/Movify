import 'package:equatable/equatable.dart';

/// A message from the team, shown on the Announcements tab.
class Announcement extends Equatable {
  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, title, body, createdAt];
}
