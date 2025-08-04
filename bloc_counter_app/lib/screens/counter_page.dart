import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';
import '../bloc/counter_state.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter with flutter_bloc')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FloatingActionButton(
              heroTag: 'dec',
              onPressed: () =>
                  context.read<CounterBloc>().add(DecrementCounter()),
              child: Icon(Icons.remove),
            ),
            SizedBox(width: 30),
            BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                return Text('${state.counter}', style: TextStyle(fontSize: 40));
              },
            ),
            SizedBox(width: 30),
            FloatingActionButton(
              heroTag: 'inc',
              onPressed: () =>
                  context.read<CounterBloc>().add(IncrementCounter()),
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
