import 'package:flutter/material.dart';
import 'hello_world.dart';
import 'column_widget.dart';
import 'row_widget.dart';
import 'stateless_stateful.dart';
import 'form_widget.dart';
import 'fungsi_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Modul 1 - Yanuardy',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Utama - Tugas Modul 1')),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal, // scroll ke samping
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _menuButton(context, 'Hello World', const HelloWorldPage()),
              _menuButton(context, 'Column Widget', const ColumnWidgetPage()),
              _menuButton(context, 'Row Widget', const RowWidgetPage()),
              _menuButton(
                context,
                'Stateless & Stateful',
                const WidgetExample(),
              ),
              _menuButton(context, 'Form Input', const FormApp()),
              _menuButton(context, 'Pemisahan Widget', const SplitWidgetApp()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(150, 80), // ukuran tombol lebih besar
          backgroundColor: Colors.blueAccent,
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }
}
