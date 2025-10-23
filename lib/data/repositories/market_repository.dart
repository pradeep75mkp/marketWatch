import '../services/ticker_service.dart';

class MarketRepository {
  final TickerService service;

  MarketRepository(this.service);

  Stream<TickerUpdate> getTickerStream() => service.start();

  void dispose() => service.stop();
}
