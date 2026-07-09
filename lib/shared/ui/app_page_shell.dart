import 'package:flutter/material.dart';

class AppPageShell extends StatelessWidget {
  const AppPageShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF3DF), Color(0xFFFFFAF2)],
          ),
        ),
        child: SafeArea(child: child),
      ),
    );
  }
}
