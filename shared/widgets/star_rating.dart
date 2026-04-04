import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final int stars;
  final double size;
  final Color? starColor;
  final Color? emptyColor;

  const StarRating({
    super.key,
    required this.stars,
    this.size = 24,
    this.starColor,
    this.emptyColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final isFilled = index < stars;
        return Icon(
          isFilled ? Icons.star : Icons.star_border,
          size: size,
          color: isFilled
              ? (starColor ?? Colors.amber)
              : (emptyColor ?? Colors.grey.shade300),
        );
      }),
    );
  }
}
