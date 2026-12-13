import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// One column of posters that scrolls itself slowly, without end. [speed] is
/// milliseconds per pixel, so a bigger number is slower. Stays still under
/// reduced motion.
class InfiniteScrollingListView extends StatefulWidget {
  const InfiniteScrollingListView({
    super.key,
    required this.posters,
    required this.speed,
    required this.initialScrollOffset,
    this.itemExtent = 166,
    this.tileWidth,
  });

  final List<String> posters;
  final int speed;
  final double initialScrollOffset;
  final double itemExtent;
  final double? tileWidth;

  @override
  State<InfiniteScrollingListView> createState() =>
      _InfiniteScrollingListViewState();
}

class _InfiniteScrollingListViewState extends State<InfiniteScrollingListView> {
  late final ScrollController _controller = ScrollController(
    initialScrollOffset: widget.initialScrollOffset,
  );

  @override
  void initState() {
    super.initState();
    // Let initial image decoding and WelcomeContent entrances settle first.
    Future<void>.delayed(Motion.medium, () {
      if (mounted) {
        _autoScroll();
      }
    });
  }

  void _autoScroll() {
    if (!mounted || !_controller.hasClients || Motion.reduced(context)) {
      return;
    }
    final maxExtent = _controller.position.maxScrollExtent;
    final distance = maxExtent - _controller.offset;

    _controller.animateTo(
      maxExtent,
      duration: Duration(milliseconds: (distance * widget.speed).toInt()),
      curve: Curves.linear,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: ListView.builder(
      controller: _controller,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 10000,
      itemExtent: widget.itemExtent,
      scrollCacheExtent: ScrollCacheExtent.pixels(widget.itemExtent),
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.all(Space.sm),
        child: _PosterTile(
          url: widget.posters[index % widget.posters.length],
          tileWidth: widget.tileWidth,
        ),
      ),
    ),
  );
}

class _PosterTile extends StatelessWidget {
  const _PosterTile({required this.url, this.tileWidth});

  final String url;
  final double? tileWidth;

  @override
  Widget build(BuildContext context) {
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);
    final memCacheWidth = tileWidth != null
        ? (tileWidth! * pixelRatio).round()
        : null;

    return ClipRRect(
      borderRadius: BorderRadius.circular(Radii.lg),
      child: ColoredBox(
        color: context.colors.surfacePlaceholderImage,
        child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          memCacheWidth: memCacheWidth,
          errorWidget: (_, _, _) => const SizedBox.shrink(),
        ),
      ),
    );
  }
}
