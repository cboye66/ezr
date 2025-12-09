import 'package:flutter/material.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator()
    );
  }
}

class LogoName extends StatelessWidget {
  const LogoName({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "EasyRiz",
      style:
          TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),
    );
  }
}

