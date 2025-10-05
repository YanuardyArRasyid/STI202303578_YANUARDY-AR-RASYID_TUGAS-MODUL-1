import 'package:flutter/material.dart';

class SplitWidgetApp extends StatelessWidget {
  const SplitWidgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pemisahan Widget')),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildText(),
          const SizedBox(height: 20),
          buildButton(),
        ],
      ),
    );
  }

  Widget buildText() {
    return const Text('Ini Widget dari Fungsi', style: TextStyle(fontSize: 20));
  }

  Widget buildButton() {
    return ElevatedButton(
      onPressed: () {},
      child: const Text('Tombol dari Fungsi'),
    );
  }
}
