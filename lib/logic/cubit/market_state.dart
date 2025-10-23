import 'package:equatable/equatable.dart';
import '../../domain/entities/ticker.dart';

class MarketState extends Equatable {
  final Map<String, Ticker> tickers;
  final bool paused;

  const MarketState({
    required this.tickers,
    this.paused = false,
  });

  MarketState copyWith({
    Map<String, Ticker>? tickers,
    bool? paused,
  }) =>
      MarketState(
        tickers: tickers ?? this.tickers,
        paused: paused ?? this.paused,
      );

  @override
  List<Object?> get props => [tickers, paused];
}
