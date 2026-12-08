import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/home/presentation/extensions/main_vertical_card_extention.dart';
import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';
import 'package:movify/features/recently_viewed/presentation/mappers/viewed_title_mapper.dart';

extension RecentlyViewedLinks on BuildContext {
  void openViewedTitle(ViewedTitle title, {String? heroTag}) => pushNamed(
    title.contentType == ContentType.movies
        ? RouteName.movieDetail
        : RouteName.tvDetail,
    pathParameters: {'id': title.id.toString()},
    extra: title.toCard().toNavigationData(heroTag: heroTag),
  );

  void openRecentlyViewed() => pushNamed(RouteName.recentlyViewed);
}
