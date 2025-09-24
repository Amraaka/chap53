import 'package:flutter/material.dart';
import './star.dart';

class StarRating extends StatelessWidget {
  final Color color;
  final int value;
  final double starSize;
  const StarRating({
    super.key,
    required this.value,
    this.color = Colors.deepOrange,
    this.starSize = 25,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        value,
        (_) => Padding(
          padding: const EdgeInsets.all(2.0),
          child: Star(color: color, size: starSize),
        ),
      ),
    );
  }
}
