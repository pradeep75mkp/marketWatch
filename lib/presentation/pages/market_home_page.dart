import 'package:flutter/material.dart';
import '../../logic/cubit/theme_cubit.dart';
import '../widgets/pause_toggle.dart';
import '../widgets/summary_bar.dart';
import '../widgets/ticker_row.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/market_cubit.dart';
import '../../../logic/cubit/market_state.dart';

class MarketHomePage extends StatelessWidget {
  const MarketHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Market Terminal'),
   actions: [
          const PauseToggle(),
      const SizedBox(width: 12),
      IconButton(
        icon: Icon(
          context.watch<ThemeCubit>().state == ThemeMode.light
              ? Icons.dark_mode
              : Icons.light_mode,
        ),
        tooltip: 'Toggle Theme',
        onPressed: () => context.read<ThemeCubit>().toggleTheme(),
      ),
      ],
      ),
      body: Column(
        children: const [
          SummaryBar(),
          Expanded(child: _TickerList()),
        ],
      ),
    );
  }
}

class _TickerList extends StatelessWidget {
  const _TickerList();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketCubit, MarketState>(
      builder: (context, state) {
        final symbols = state.tickers.keys.toList();
        return ListView.builder(
          itemCount: symbols.length,
          itemBuilder: (context, index) {
            return TickerRow(symbol: symbols[index]);
          },
        );
      },
    );
  }
}
