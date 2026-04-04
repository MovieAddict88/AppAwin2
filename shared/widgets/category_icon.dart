import 'package:flutter/material.dart';

class CategoryIcon extends StatelessWidget {
  final String category;
  final double size;
  final Color? color;

  const CategoryIcon({
    super.key,
    required this.category,
    this.size = 48,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    IconData iconData;
    Color defaultColor;

    switch (category.toLowerCase()) {
      case 'quiz':
        iconData = Icons.quiz;
        defaultColor = Colors.purple;
        break;
      case 'dragdrop':
        iconData = Icons.compare_arrows;
        defaultColor = Colors.orange;
        break;
      case 'puzzle':
        iconData = Icons.extension;
        defaultColor = Colors.blue;
        break;
      case 'memory':
        iconData = Icons.style;
        defaultColor = Colors.pink;
        break;
      case 'crossword':
        iconData = Icons.grid_on;
        defaultColor = Colors.teal;
        break;
      case 'story':
        iconData = Icons.menu_book;
        defaultColor = Colors.amber;
        break;
      default:
        iconData = Icons.games;
        defaultColor = Colors.grey;
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color ?? defaultColor,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(
        iconData,
        color: Colors.white,
        size: size * 0.6,
      ),
    );
  }
}
