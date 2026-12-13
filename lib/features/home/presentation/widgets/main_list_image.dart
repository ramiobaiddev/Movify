import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';

class MainListImage extends StatelessWidget {
  const MainListImage({super.key, required this.posterPath});
  final String posterPath;

  @override
  Widget build(BuildContext context) => CachedNetworkImage(
    imageBuilder: (context, imageProvider) => DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(image: imageProvider, fit: .cover),
      ),
    ),
    imageUrl: tmdbImageSize(.w185, posterPath),
    width: 60,
    height: 80,
    memCacheWidth: (60 * MediaQuery.devicePixelRatioOf(context)).round(),
    fit: BoxFit.cover,
    errorWidget: (context, url, error) => Container(
      width: 60,
      height: 80,
      color: Colors.grey.withValues(alpha: 0.2),
      child: const Icon(Icons.broken_image, color: Colors.grey),
    ),
  );
}
