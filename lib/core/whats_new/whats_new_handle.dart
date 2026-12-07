import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Small grab bar at the top of the What's new bottom sheet.
class WhatsNewHandle extends StatelessWidget {
  const WhatsNewHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: Space.md),
      child: Center(
        child: Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: context.colors.iconSecondary,
            borderRadius: const BorderRadius.all(Radius.circular(Radii.full)),
          ),
        ),
      ),
    );
  }
}
