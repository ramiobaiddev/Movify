import 'package:flutter/material.dart';

/// Displays the current app version vs. required minimum version as pills.
class VersionDiffPills extends StatelessWidget {
  const VersionDiffPills({
    super.key,
    required this.currentVersion,
    required this.requiredVersion,
  });

  final String currentVersion;
  final String requiredVersion;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _VersionPill(
          label: currentVersion,
          backgroundColor: const Color(0xFF252836),
          textColor: const Color(0xFF92929D),
        ),
        const SizedBox(width: 12),
        const Icon(
          Icons.arrow_forward_rounded,
          size: 20,
          color: Color(0xFF93C5FD),
        ),
        const SizedBox(width: 12),
        _VersionPill(
          label: requiredVersion,
          backgroundColor: const Color(0xFF2563EB),
          textColor: Colors.white,
        ),
      ],
    );
  }
}

class _VersionPill extends StatelessWidget {
  const _VersionPill({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
