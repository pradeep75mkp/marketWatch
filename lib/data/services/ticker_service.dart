import 'dart:async';
import 'dart:math';

class TickerUpdate {
  final String symbol;
  final double price;
  final DateTime timestamp;

  TickerUpdate(this.symbol, this.price) : timestamp = DateTime.now();
}

class TickerService {
  final List<String> symbols;
  final Duration updateFreq;
  final Random _rng = Random();

  StreamController<TickerUpdate>? _controller;
  Timer? _timer;

  TickerService({
    required this.symbols,
    this.updateFreq = const Duration(milliseconds: 900),
  });

  Stream<TickerUpdate> start() {
    _controller ??= StreamController.broadcast();
    final prices = {for (var s in symbols) s: 100 + _rng.nextDouble() * 900};

    _timer = Timer.periodic(updateFreq, (_) {
      final count = 1 + _rng.nextInt(symbols.length ~/ 2);
      for (var i = 0; i < count; i++) {
        final sym = symbols[_rng.nextInt(symbols.length)];
        final old = prices[sym]!;
        final next = (old * (1 + (_rng.nextDouble() * 2 - 1) * 0.01))
            .clamp(0.01, double.infinity);
        prices[sym] = double.parse(next.toStringAsFixed(2));
        _controller?.add(TickerUpdate(sym, prices[sym]!));
      }
    });

    return _controller!.stream;
  }

  void stop() {
    _timer?.cancel();
    _controller?.close();
  }
}
