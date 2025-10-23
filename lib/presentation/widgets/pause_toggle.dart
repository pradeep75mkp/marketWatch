import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/market_cubit.dart';
import '../../../logic/cubit/market_state.dart';

class PauseToggle extends StatelessWidget {
  const PauseToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketCubit, MarketState>(
      builder: (context, state) => Row(
        children: [
          const Text('Pause'),
          Switch(
            value: state.paused,
            onChanged: (_) => context.read<MarketCubit>().togglePause(),
          ),
        ],
      ),
    );
  }
}
