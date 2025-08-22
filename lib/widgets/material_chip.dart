import 'package:flutter/material.dart';

class MaterialChip extends StatelessWidget {
  final String label;
  final Color color;
  const MaterialChip(this.label, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label),
    );
  }
}
