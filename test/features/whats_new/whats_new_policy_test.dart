import 'package:flutter_test/flutter_test.dart';
import 'package:movify/features/whats_new/domain/whats_new_policy.dart';

void main() {
  bool show(String current, [String? lastSeen]) =>
      WhatsNewPolicy.shouldShow(current: current, lastSeen: lastSeen);

  test('a new minor version shows it', () {
    expect(show('1.2.0', '1.1.4'), isTrue);
  });

  test('a new major version shows it', () {
    expect(show('2.0.0', '1.9.0'), isTrue);
  });

  test('a patch does not', () {
    expect(show('1.1.5', '1.1.0'), isFalse);
  });

  test('the same or an older version does not', () {
    expect(show('1.1.0', '1.1.0'), isFalse);
    expect(show('1.0.9', '1.1.0'), isFalse);
  });

  test('an install that never recorded a version counts as 1.0', () {
    expect(show('1.0.1'), isFalse);
    expect(show('1.1.0'), isTrue);
  });

  test('ignores the build number and odd formats', () {
    expect(show('1.2', '1.1.0'), isTrue);
    expect(show('x', '1.0.0'), isFalse);
  });
}
