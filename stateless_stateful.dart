import 'package:flutter/material.dart';

class WidgetExample extends StatelessWidget {
  const WidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    // Jangan membuat MaterialApp kedua di sini - kembalikan langsung Scaffold
    return Scaffold(
      appBar: AppBar(title: const Text('Stateless & Stateful Widget')),
      body: const Center(child: StatefulCounter()),
    );
  }
}

class StatefulCounter extends StatefulWidget {
  const StatefulCounter({super.key});

  @override
  State<StatefulCounter> createState() => _StatefulCounterState();
}

class _StatefulCounterState extends State<StatefulCounter> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Counter: $counter', style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            setState(() {
              counter++;
            });
          },
          child: const Text('Tambah'),
        ),
      ],
    );
  }
}
