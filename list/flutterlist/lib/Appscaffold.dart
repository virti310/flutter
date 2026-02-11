// ignore: file_names
import 'package:flutter/material.dart';

class App_scaffold extends StatefulWidget {
  final Widget mychildren;
  const App_scaffold({super.key, required this.mychildren});

  @override
  State<App_scaffold> createState() => _App_scaffoldState();
}

class _App_scaffoldState extends State<App_scaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("my app"),
      ),
      body: widget.mychildren,   
    );
  }
}