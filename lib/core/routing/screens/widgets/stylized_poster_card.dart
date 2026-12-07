import 'package:flutter/material.dart';

/// Stylized movie/series poster card used in blocking state illustrations.
class StylizedPosterCard extends StatelessWidget {
  const StylizedPosterCard({
    super.key,
    required this.accentColor,
    this.highlighted = false,
    this.width,
    this.height,
  });

  static const Color _surfacePrimary = Color(0xFF1F1D2B);
  static const Color _primaryDefault = Color(0xFF2563EB);
  static const Color _primary300 = Color(0xFF93C5FD);

  final Color accentColor;
  final bool highlighted;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: highlighted
                ? _primary300
                : Colors.white.withValues(alpha: 0.08),
            width: highlighted ? 1.5 : 1,
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [accentColor, _surfacePrimary],
          ),
          boxShadow: highlighted
              ? [
                  BoxShadow(
                    color: _primaryDefault.withValues(alpha: 0.28),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ]
              : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: FractionallySizedBox(
                    widthFactor: 0.68,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              FractionallySizedBox(
                widthFactor: 0.72,
                child: Container(
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              FractionallySizedBox(
                widthFactor: 0.44,
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
