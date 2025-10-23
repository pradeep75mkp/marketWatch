import 'package:equatable/equatable.dart';

class Ticker extends Equatable {
  final String symbol;
  final double price;
  final double previousPrice;
  final List<double> history;

  const Ticker({
    required this.symbol,
    required this.price,
    required this.previousPrice,
    required this.history,
  });

  double get change => price - previousPrice;
  double get changePercent =>
      previousPrice == 0 ? 0 : (change / previousPrice) * 100;

  Ticker copyWith({
    double? price,
    double? previousPrice,
    List<double>? history,
  }) {
    return Ticker(
      symbol: symbol,
      price: price ?? this.price,
      previousPrice: previousPrice ?? this.previousPrice,
      history: history ?? this.history,
    );
  }

  @override
  List<Object?> get props => [symbol, price, previousPrice, history];
}
