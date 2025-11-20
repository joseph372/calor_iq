import 'package:flutter/material.dart';
import 'profile.dart';

void main() {
  runApp(const CaloIq());
}

class CaloIq extends StatelessWidget {
  const CaloIq({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:   ProfileScreen (),
    );
  }
}








