import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:forms_app/presentation/providers/blocs/counter_bloc/counter_bloc.dart';

class BlocCounterScreen extends StatelessWidget {
  static const String name = 'bloc-counter-screen';

  const BlocCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => CounterBloc(), child: const _BlocCounterView());
  }
}

class _BlocCounterView extends StatelessWidget {
  const _BlocCounterView();

  void incrementBy(BuildContext context, [int value = 1]) {
    // context.read<CounterBloc>().add(CounterIncremented(value));
    context.read<CounterBloc>().incrementBy(value);
  }

  void resetCounter(BuildContext context) {
    // context.read<CounterBloc>().add(CounterReset());
    context.read<CounterBloc>().resetCounter();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: context.select((CounterBloc bloc) {
          return Text('Bloc Counter: ${bloc.state.transactionCount}');
        }),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_outlined),
            onPressed: () {
              resetCounter(context);
            },
          ),
        ],
      ),
      body: Center(
        child: context.select((CounterBloc counterBloc) {
          return Text('Counter value: ${counterBloc.state.counter}');
        }),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: '1',
            child: const Text('+3'),
            onPressed: () {
              incrementBy(context, 3);
            },
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '2',
            child: const Text('+2'),
            onPressed: () {
              incrementBy(context, 2);
            },
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '3',
            child: const Text('+1'),
            onPressed: () {
              incrementBy(context);
            },
          ),
        ],
      ),
    );
  }
}
