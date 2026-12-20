import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Comprueba si hay internet de verdad: connectivity_plus solo dice si hay
/// Wi-Fi o datos, así que además se intenta resolver un dominio.
typedef ReachabilityCheck = Future<bool> Function();

Future<bool> defaultReachability() async {
  try {
    final r = await InternetAddress.lookup('google.com')
        .timeout(const Duration(seconds: 4));
    return r.isNotEmpty && r.first.rawAddress.isNotEmpty;
  } catch (_) {
    return false;
  }
}

/// Emite true (en línea) o false (sin conexión). Si el sistema no informa la
/// conectividad, se asume en línea para no bloquear al usuario.
Stream<bool> connectionStatusStream({
  required Stream<List<ConnectivityResult>> changes,
  required Future<List<ConnectivityResult>> Function() current,
  ReachabilityCheck reachable = defaultReachability,
  Duration recheckEvery = const Duration(seconds: 30),
}) async* {
  Future<bool> evaluate(List<ConnectivityResult> r) async {
    final hasNetwork = r.any((x) => x != ConnectivityResult.none);
    return hasNetwork && await reachable();
  }

  final controller = StreamController<bool>();
  Timer? timer;
  StreamSubscription<List<ConnectivityResult>>? sub;
  var last = true;

  Future<void> push(List<ConnectivityResult> r) async {
    last = await evaluate(r);
    if (!controller.isClosed) controller.add(last);
    timer?.cancel();
    // Sin conexión: vuelve a probar cada cierto tiempo.
    if (!last) {
      timer = Timer.periodic(recheckEvery, (_) async {
        final ok = await reachable();
        if (ok != last && !controller.isClosed) {
          last = ok;
          controller.add(ok);
          if (ok) timer?.cancel();
        }
      });
    }
  }

  controller.onCancel = () {
    timer?.cancel();
    sub?.cancel();
  };

  try {
    await push(await current());
    sub = changes.listen(push, onError: (_) {});
  } catch (_) {
    controller.add(true);
  }
  yield* controller.stream;
}

final connectionStatusProvider = StreamProvider<bool>((ref) {
  final c = Connectivity();
  return connectionStatusStream(
    changes: c.onConnectivityChanged,
    current: c.checkConnectivity,
  );
});

/// true mientras no se sepa lo contrario.
final isOnlineProvider = Provider<bool>(
  (ref) => ref.watch(connectionStatusProvider).asData?.value ?? true,
);
