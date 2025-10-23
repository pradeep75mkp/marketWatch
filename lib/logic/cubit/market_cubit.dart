import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/ticker.dart';
import '../../data/services/ticker_service.dart';
import 'market_state.dart';

class MarketCubit extends Cubit<MarketState> {
  final TickerService service;
  StreamSubscription<TickerUpdate>? _sub;

  MarketCubit({required this.service, required List<Ticker> initial})
      : super(MarketState(tickers: {for (var t in initial) t.symbol: t})) {
    _start();
  }

  void _start() {
    _sub = service.start().listen((update) {
      if (state.paused) return;
      final map = Map<String, Ticker>.from(state.tickers);
      final existing = map[update.symbol];
      if (existing == null) return;

      final next = existing.copyWith(
        previousPrice: existing.price,
        price: update.price,
        history: (List<double>.from(existing.history)..add(update.price))
            .takeLast(50)
            .toList(),
      );
      map[update.symbol] = next;
      emit(state.copyWith(tickers: map));
    });
  }

  void togglePause() => emit(state.copyWith(paused: !state.paused));

  @override
  Future<void> close() {
    _sub?.cancel();
    service.stop();
    return super.close();
  }
}

extension _TakeLast<E> on List<E> {
  Iterable<E> takeLast(int n) sync* {
    final start = length - n;
    for (var i = start < 0 ? 0 : start; i < length; i++) yield this[i];
  }
}
