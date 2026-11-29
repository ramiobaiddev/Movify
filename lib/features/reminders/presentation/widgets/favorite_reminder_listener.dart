import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_state.dart';
import 'package:movify/features/reminders/domain/entities/favorite_series.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';

/// Hands the favorite series to the reminders whenever the favorites load or
/// change, which is what creates episode reminders when the app opens.
class FavoriteReminderListener extends StatefulWidget {
  const FavoriteReminderListener({super.key, required this.child});

  final Widget child;

  @override
  State<FavoriteReminderListener> createState() =>
      _FavoriteReminderListenerState();
}

class _FavoriteReminderListenerState extends State<FavoriteReminderListener> {
  @override
  void initState() {
    super.initState();
    // The favorites may have loaded before this widget was built.
    _sync(context.read<FavoriteCubit>().state);
  }

  void _sync(FavoriteState state) {
    if (state is! FavoriteLoaded) {
      return;
    }

    final series = state
        .ofType(ContentType.series)
        .map(
          (f) => FavoriteSeries(
            id: f.specificId,
            title: f.title,
            posterPath: f.posterImage,
            backdropPath: f.backdropImage,
          ),
        )
        .toList();
    context.read<ReminderCubit>().syncFavorites(series);
  }

  @override
  Widget build(BuildContext context) => BlocListener<FavoriteCubit, FavoriteState>(
    listenWhen: (previous, current) => current is FavoriteLoaded,
    listener: (_, state) => _sync(state),
    child: widget.child,
  );
}
