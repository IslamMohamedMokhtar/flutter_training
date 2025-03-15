import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/counter/counter_bloc.dart';
import '../blocs/counter/counter_event.dart';
import '../blocs/counter/counter_state.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // ✅ Pushes counter up, buttons down
        children: [
          // Centered Counter Text
          Expanded(
            child: Center(
              child: BlocBuilder<CounterBloc, CounterState>(
                builder: (context, state) {
                  return Text(
                    'Count: ${state.count}',
                    style: TextStyle(fontSize: 24),
                  );
                },
              ),
            ),
          ),

          // Bottom-Aligned Row with Buttons
          Padding(
            padding: const EdgeInsets.only(bottom: 20), // Add some padding from the bottom
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center, // Center buttons horizontally
              children: [
                ElevatedButton(
                  onPressed: () => context.read<CounterBloc>().add(DecrementEvent()),
                  child: Text("-"),
                ),
                SizedBox(width: 16), // Add spacing between buttons
                ElevatedButton(
                  onPressed: () => context.read<CounterBloc>().add(IncrementEvent()),
                  child: Text("+"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
