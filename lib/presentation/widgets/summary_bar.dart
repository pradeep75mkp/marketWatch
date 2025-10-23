import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../logic/cubit/market_cubit.dart';
import '../../../logic/cubit/market_state.dart';
import '../../../domain/entities/ticker.dart';

class SummaryBar extends StatelessWidget {
  const SummaryBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
        child: BlocBuilder<MarketCubit, MarketState>(
          builder: (context, state) {
            final tickers = state.tickers.values.toList();
            if (tickers.isEmpty) return const SizedBox.shrink();

            tickers.sort((a, b) => b.changePercent.compareTo(a.changePercent));
            final topGainer = tickers.first;
            final topLoser = tickers.last;

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Top Gainer: ${topGainer.symbol} ${_fmt(topGainer)}'),
                Text('Top Loser: ${topLoser.symbol} ${_fmt(topLoser)}'),
                Text('Updated: ${DateFormat.Hms().format(DateTime.now())}'),
              ],
            );
          },
        ),
      ),
    );
  }

  String _fmt(Ticker t) {
    final sign = t.changePercent >= 0 ? '+' : '';
    return '(${sign}${t.changePercent.toStringAsFixed(2)}%)';
  }
}
