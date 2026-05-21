import 'package:flutter/material.dart';

class Containermodel extends StatelessWidget {
  final Color color;
  final double width;
  final Text text;
  final double height;
  const Containermodel({
    super.key,
    required this.color,
    required this.width,
    required this.text,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      height: 120,
      width: width,

      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(child: text),
    );
  }
}
