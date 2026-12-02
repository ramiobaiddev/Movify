import 'package:flutter_test/flutter_test.dart';

import 'notification_access_fakes.dart';

void main() {
  final now = DateTime(2026, 12, 2, 10);

  test('unknown until checked, and unknown is not off', () {
    final cubit = accessCubit();

    expect(cubit.state.granted, isNull);
    expect(cubit.state.isOff, isFalse);
  });

  test('never prompts when notifications are already on', () async {
    final cubit = accessCubit(granted: true);

    expect(await cubit.shouldPrompt(force: true), isFalse);
  });

  test('prompts a new user whose notifications are off', () async {
    final cubit = accessCubit(granted: false, clock: () => now);

    expect(await cubit.shouldPrompt(force: false), isTrue);
    expect(cubit.state.isOff, isTrue);
  });

  test('an automatic prompt waits out the cooldown, a tap does not', () async {
    final store = MemoryPromptStore()..at = now.subtract(const Duration(days: 2));
    final cubit = accessCubit(granted: false, store: store, clock: () => now);

    expect(await cubit.shouldPrompt(force: false), isFalse);
    expect(await cubit.shouldPrompt(force: true), isTrue);
  });

  test('an automatic prompt comes back after the cooldown', () async {
    final store = MemoryPromptStore()..at = now.subtract(const Duration(days: 8));
    final cubit = accessCubit(granted: false, store: store, clock: () => now);

    expect(await cubit.shouldPrompt(force: false), isTrue);
    expect(store.at, now);
  });

  test('allow turns it on when the user accepts', () async {
    final repo = FakeSettingsRepo(granted: false)..canGrant = true;
    final cubit = accessCubit(repo: repo);

    expect(await cubit.allow(), isTrue);
    expect(cubit.state.granted, isTrue);
  });

  test('allow sends the user to phone settings once the system stops asking',
      () async {
    final repo = FakeSettingsRepo(granted: false, permanentlyDenied: true);
    final cubit = accessCubit(repo: repo);
    await cubit.refresh();

    expect(await cubit.allow(), isFalse);
    expect(repo.opened, 1);
  });
}
