import '../../domain/entities/ticker.dart';

class TickerModel {
  final String symbol;
  final double price;
  final double previousPrice;
  final List<double> history;

  const TickerModel({
    required this.symbol,
    required this.price,
    required this.previousPrice,
    required this.history,
  });

  factory TickerModel.fromEntity(Ticker ticker) {
    return TickerModel(
      symbol: ticker.symbol,
      price: ticker.price,
      previousPrice: ticker.previousPrice,
      history: List<double>.from(ticker.history),
    );
  }

  Ticker toEntity() => Ticker(
    symbol: symbol,
    price: price,
    previousPrice: previousPrice,
    history: history,
  );

  TickerModel copyWith({
    String? symbol,
    double? price,
    double? previousPrice,
    List<double>? history,
  }) {
    return TickerModel(
      symbol: symbol ?? this.symbol,
      price: price ?? this.price,
      previousPrice: previousPrice ?? this.previousPrice,
      history: history ?? this.history,
    );
  }

  Map<String, dynamic> toJson() => {
    'symbol': symbol,
    'price': price,
    'previousPrice': previousPrice,
    'history': history,
  };

  factory TickerModel.fromJson(Map<String, dynamic> json) {
    return TickerModel(
      symbol: json['symbol'] as String,
      price: (json['price'] as num).toDouble(),
      previousPrice: (json['previousPrice'] as num).toDouble(),
      history: (json['history'] as List<dynamic>).map((e) => (e as num).toDouble()).toList(),
    );
  }
}
