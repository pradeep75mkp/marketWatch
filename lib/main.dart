import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/services/ticker_service.dart';
import 'logic/cubit/market_cubit.dart';
import 'logic/cubit/theme_cubit.dart';
import 'presentation/pages/market_home_page.dart';
import 'presentation/theme/app_theme.dart';
import 'domain/entities/ticker.dart';
import 'dart:math';

void main() {
  final symbols = ['INFY', 'RELIANCE', 'SBIN', 'TCS', 'HDFCBANK', 'ITC', 'ONGC', 'ICICIBANK'];
  final rng = Random();
  final initial = symbols.map((s) => Ticker(
    symbol: s,
    price: 100 + rng.nextDouble() * 900,
    previousPrice: 0,
    history: [],
  )).toList();

  final service = TickerService(symbols: symbols);

  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => MarketCubit(service: service, initial: initial)),
      BlocProvider(create: (_) => ThemeCubit()),
    ],
    child: const MiniMarketApp(),
  ));
}

class MiniMarketApp extends StatelessWidget {
  const MiniMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) {
        return MaterialApp(
          title: 'Mini Market Terminal',
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: mode,
          home: const MarketHomePage(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
