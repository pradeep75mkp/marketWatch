import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/market_cubit.dart';
import '../../../logic/cubit/market_state.dart';
import '../../../domain/entities/ticker.dart';

class TickerRow extends StatefulWidget {
  final String symbol;
  const TickerRow({required this.symbol, super.key});

  @override
  State<TickerRow> createState() => _TickerRowState();
}

class _TickerRowState extends State<TickerRow> with SingleTickerProviderStateMixin {
  bool _highlight = false;

  void _flash() {
    setState(() => _highlight = true);
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _highlight = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<MarketCubit, MarketState, Ticker?>(
      selector: (state) => state.tickers[widget.symbol],
      builder: (context, ticker) {
        if (ticker == null) return const SizedBox.shrink();
        if (ticker.price != ticker.previousPrice) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _flash());
        }

        final change = ticker.change;
        final changePct = ticker.changePercent;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _highlight
                ? (change >= 0
                ? Colors.green.withOpacity(0.12)
                : Colors.red.withOpacity(0.12))
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Expanded(
                  flex: 2,
                  child: Text(ticker.symbol,
                      style: const TextStyle(fontWeight: FontWeight.bold))),
              Expanded(
                  flex: 3,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(ticker.price.toStringAsFixed(2),
                            style: const TextStyle(fontSize: 16)),
                        Text(
                          '${change >= 0 ? '+' : ''}${change.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ])),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(
                  '${changePct >= 0 ? '+' : ''}${changePct.toStringAsFixed(2)}%',
                  style: TextStyle(color: changePct >= 0 ? Colors.green : Colors.red),
                ),
                SizedBox(height: 40, width: 80, child: _MiniSparkline(data: ticker.history)),
              ]),
            ],
          ),
        );
      },
    );
  }
}

class _MiniSparkline extends StatelessWidget {
  final List<double> data;
  const _MiniSparkline({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();
    final spots = <FlSpot>[];
    for (var i = 0; i < data.length; i++) {
      spots.add(FlSpot(i.toDouble(), data[i]));
    }
    final minY = data.reduce(min);
    final maxY = data.reduce(max);
    return LineChart(LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: (data.length - 1).toDouble(),
      minY: minY,
      maxY: maxY,
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          dotData: FlDotData(show: false),
          belowBarData: BarAreaData(show: false),
        )
      ],
    ));
  }
}
