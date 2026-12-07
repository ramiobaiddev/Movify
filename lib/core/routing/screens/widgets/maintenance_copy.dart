import 'package:flutter/material.dart';
import 'package:movify/core/routing/screens/widgets/restocking_shelf_illustration.dart';

/// The illustration, title and message of the Maintenance screen.
class MaintenanceCopy extends StatelessWidget {
  const MaintenanceCopy({
    super.key,
    required this.title,
    required this.message,
    this.illustration = const RestockingShelfIllustration(),
  });

  final String title;
  final String message;
  final Widget illustration;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: illustration),
            const SizedBox(height: 32),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(
                color: Color(0xFFEBEBEF),
                fontSize: 15,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
