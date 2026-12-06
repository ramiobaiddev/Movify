import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/ads/ads_gate.dart';
import 'package:movify/core/whats_new/whats_new_gate.dart';
import 'package:movify/core/whats_new/whats_new_sheet.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar.dart';
import 'package:movify/shared/presentation/widgets/navigation/bottom_bar_collapse_controller.dart';
import 'package:movify/shared/presentation/widgets/navigation/tab_reselect_scope.dart';

class NavigationViews extends HookWidget {
  const NavigationViews({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final reselectController = useMemoized(TabReselectController.new);
    useEffect(() => reselectController.dispose, [reselectController]);
    final collapse = useMemoized(BottomBarCollapseController.new);
    useEffect(() => collapse.dispose, [collapse]);

    useMemoized(AdsGate.start);

    useEffect(() {
      if (!WhatsNewGate.shouldShow()) {
        return null;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!context.mounted) {
          return;
        }
        await WhatsNewGate.markSeen();
        if (!context.mounted) {
          return;
        }
        await showWhatsNewSheet(context);
      });
      return null;
    }, const []);

    return TabReselectScope(
      controller: reselectController,
      child: PopScope(
        canPop: navigationShell.currentIndex == 0,
        onPopInvokedWithResult: (didPop, result) async {
          if (!didPop) {
            _onItemTapped(0, context, reselectController, collapse);
          }
        },
        child: Scaffold(
          extendBody: true,
          // The bar shrinks while any tab scrolls down.
          body: NotificationListener<ScrollNotification>(
            onNotification: collapse.onNotification,
            child: navigationShell,
          ),
          bottomNavigationBar: ValueListenableBuilder<bool>(
            valueListenable: collapse,
            builder: (context, collapsed, _) => FloatingBottomBar(
              collapsed: collapsed,
              currentIndex: navigationShell.currentIndex,
              onTap: (index) =>
                  _onItemTapped(index, context, reselectController, collapse),
              destinations: NavigationItems.values
                  .map(
                    (item) => FloatingBottomBarDestination(
                      label: item.localizedLabel(context),
                      selectedIcon: item.selectedIcon,
                      unselectedIcon: item.unselectedIcon,
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }

  void _onItemTapped(
    int index,
    BuildContext context,
    TabReselectController reselectController,
    BottomBarCollapseController collapse,
  ) {
    collapse.expand();
    final reselected = index == navigationShell.currentIndex;
    navigationShell.goBranch(index, initialLocation: reselected);
    if (reselected) {
      reselectController.notify(index);
    }
  }
}

enum NavigationItems { home, discover, favorite, profile }

extension NavigationItemsExtension on NavigationItems {
  String localizedLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (this) {
      NavigationItems.home => l10n.home,
      NavigationItems.discover => l10n.discover,
      NavigationItems.favorite => l10n.favorites,
      NavigationItems.profile => l10n.profile,
    };
  }

  IconData get selectedIcon => switch (this) {
    NavigationItems.home => Icons.home_rounded,
    NavigationItems.discover => Icons.search_rounded,
    NavigationItems.favorite => Icons.favorite_rounded,
    NavigationItems.profile => Icons.person_rounded,
  };

  IconData get unselectedIcon => switch (this) {
    NavigationItems.home => Icons.home_outlined,
    NavigationItems.discover => Icons.search_rounded,
    NavigationItems.favorite => Icons.favorite_border_rounded,
    NavigationItems.profile => Icons.person_outline_rounded,
  };
}
