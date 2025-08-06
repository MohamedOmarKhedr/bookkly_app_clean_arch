import 'dart:async';
import 'dart:ui';

class Debouncer {
  final Duration delay;
  Timer? _timer;
  VoidCallback? _callback;

  Debouncer({this.delay = const Duration(milliseconds: 500)});

  /// Calls the provided [callback] after the specified [delay].
  /// If [call] is invoked again before the [delay] expires,
  /// the previous call is canceled and a new timer is started.
  /// 
  void call(VoidCallback callback) {
    _callback = callback;
    _timer?.cancel(); // Cancel any existing timer
    _timer = Timer(delay, () {
      _callback?.call(); // Execute the callback after the delay
    });
  }

  /// Cancels any active debounce timer.
  void dispose() {
    _timer?.cancel();
  }
}