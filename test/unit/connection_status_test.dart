import 'dart:async';

import 'package:build_ai/core/connectivity/connection_status.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Con Wi-Fi e internet real está en línea', () async {
    final s = connectionStatusStream(
      changes: const Stream.empty(),
      current: () async => [ConnectivityResult.wifi],
      reachable: () async => true,
    );
    expect(await s.first, isTrue);
  });

  test('Con Wi-Fi pero sin internet real está sin conexión', () async {
    final s = connectionStatusStream(
      changes: const Stream.empty(),
      current: () async => [ConnectivityResult.wifi],
      reachable: () async => false,
      recheckEvery: const Duration(hours: 1),
    );
    expect(await s.first, isFalse);
  });

  test('Sin red no intenta conectarse y queda sin conexión', () async {
    var checked = false;
    final s = connectionStatusStream(
      changes: const Stream.empty(),
      current: () async => [ConnectivityResult.none],
      reachable: () async {
        checked = true;
        return true;
      },
      recheckEvery: const Duration(hours: 1),
    );
    expect(await s.first, isFalse);
    expect(checked, isFalse);
  });

  test('Sigue los cambios de red', () async {
    final changes = StreamController<List<ConnectivityResult>>();
    final s = connectionStatusStream(
      changes: changes.stream,
      current: () async => [ConnectivityResult.mobile],
      reachable: () async => true,
      recheckEvery: const Duration(hours: 1),
    );
    final values = <bool>[];
    final sub = s.listen(values.add);
    await Future<void>.delayed(Duration.zero);
    changes.add([ConnectivityResult.none]);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    changes.add([ConnectivityResult.wifi]);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(values, [true, false, true]);
    await sub.cancel();
    await changes.close();
  });

  test('Si el sistema no informa la red, se asume en línea', () async {
    final s = connectionStatusStream(
      changes: const Stream.empty(),
      current: () async => throw Exception('sin plugin'),
    );
    expect(await s.first, isTrue);
  });
}
