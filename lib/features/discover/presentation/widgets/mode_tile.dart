import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/discover/presentation/models/mood.dart';

class MoodTile extends StatelessWidget {
  const MoodTile({super.key, required this.mood, required this.onTap});

  final Mood mood;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [mood.from, mood.to]),
          borderRadius: BorderRadius.circular(Radii.md),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Space.lg),
          child: Row(
            children: [
              SvgPicture.asset(mood.emoji, height: 24, width: 24),

              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  mood.label,
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.textOnImage,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
