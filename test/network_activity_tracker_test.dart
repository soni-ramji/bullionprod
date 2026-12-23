import 'dart:async';

import 'package:bullionprod/service/NetworkActivityTracker.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('tracks concurrent requests until each one finishes', () async {
    final firstResponse = Completer<void>();
    final secondResponse = Completer<void>();

    final firstRequest = NetworkActivityTracker.track(
      () => firstResponse.future,
    );
    final secondRequest = NetworkActivityTracker.track(
      () => secondResponse.future,
    );

    expect(NetworkActivityTracker.activeRequestCount.value, 2);

    firstResponse.complete();
    await firstRequest;
    expect(NetworkActivityTracker.activeRequestCount.value, 1);

    secondResponse.complete();
    await secondRequest;
    expect(NetworkActivityTracker.activeRequestCount.value, 0);
  });

  test('clears the active request count when a request fails', () async {
    final request = NetworkActivityTracker.track<void>(() async {
      throw StateError('request failed');
    });

    await expectLater(request, throwsA(isA<StateError>()));
    expect(NetworkActivityTracker.activeRequestCount.value, 0);
  });
}
