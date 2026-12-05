import 'package:flutter/widgets.dart';

/// Motion tokens. Mirror the Figma `motion` collection.
///
/// Durations: [quick] press and switches, [short] fades and state changes,
/// [medium] entrances and reveals, [long] Hero and other large transitions.
abstract final class Motion {
  static const Duration quick = Duration(milliseconds: 120);
  static const Duration short = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration long = Duration(milliseconds: 450);

  /// Things appearing.
  static const Curve enter = Curves.easeOutCubic;

  /// Things leaving.
  static const Curve exit = Curves.easeInCubic;

  /// State changes.
  static const Curve standard = Curves.easeInOutCubic;

  /// Overshoot, for the heart pop and the number on the Home bell.
  static const Curve spring = Curves.easeOutBack;

  /// One ring of the Home bell: a few swings that settle.
  static const Duration ring = Duration(milliseconds: 700);

  /// How far the bell swings at first, in radians (about 17 degrees). Each
  /// swing after it is smaller.
  static const double ringAngle = 0.3;

  /// Delay between neighbours in a staggered entrance. Items past
  /// [staggerMaxItems] appear without an entrance.
  static const Duration staggerStep = Duration(milliseconds: 40);

  /// One slow swing of an ambient float, up and back down.
  static const Duration ambient = Duration(seconds: 6);

  /// How far an ambient float moves, in logical pixels.
  static const double driftDistance = 4;
  static const int staggerMaxItems = 8;

  /// Scale of a pressed tappable.
  static const double pressScale = 0.96;

  /// How far an entrance rises, in logical pixels.
  static const double riseOffset = 12;

  /// True when the system asks for reduced motion.
  static bool reduced(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  /// [duration], or zero when the system asks for reduced motion.
  static Duration resolve(BuildContext context, Duration duration) =>
      reduced(context) ? Duration.zero : duration;

  static Duration staggerDelay(int index) => staggerStep * index;
}
