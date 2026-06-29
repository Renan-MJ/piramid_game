import 'package:signals/signals.dart';

class Command {
  final Signal<bool> _running = signal(false);
  final Signal<String?> _erro = signal(null);

  bool get isRunning => _running.value;
  String? get erro => _erro.value;

  Signal<bool> get runningSignal => _running;
  Signal<String?> get erroSignal => _erro;

  Future<void> execute(Future<void> Function() action) async {
    _running.value = true;
    _erro.value = null;
    try {
      await action();
    } catch (e) {
      _erro.value = e.toString();
    } finally {
      _running.value = false;
    }
  }
}
