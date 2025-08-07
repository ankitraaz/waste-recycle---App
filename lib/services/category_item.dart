import 'package:flutter/material.dart';
import 'package:waste_recycle/services/widget_support.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String imagePath;

  const CategoryItem({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 237, 234, 234),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black26, width: 1.0),
          ),
          child: Image.asset(
            imagePath,
            height: 60,
            width: 60,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 8.0),
        Text(title, style: AppWidget.normaltextstyle(16.0)),
      ],
    );
  }
}
