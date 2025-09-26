import 'package:flutter/material.dart';

class Custom_button extends StatelessWidget {
  final TextEditingController controller;
  final double height;
  final double width;
  final Color color;
  final String inputText;

  // ✅ Named constructor with named parameters
  const Custom_button.input({
    super.key,
    required this.controller,
    required this.height,
    required this.width,
    required this.color,
    required this.inputText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              blurRadius: 3,
              spreadRadius: 4,
              offset: const Offset(3, 4),
            ),
          ],
        ),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: inputText,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          ),
        ),
      ),
    );
  }
}
