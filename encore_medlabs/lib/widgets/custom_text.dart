import 'package:flutter/material.dart';

class CustomTextTitle extends StatelessWidget {
  const CustomTextTitle({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 26,
        color: Colors.white,
      ),
    );
  }
}

class SubtitleText extends StatelessWidget {
  const SubtitleText(
      {super.key,
      required this.text,
      this.size = 14,
      this.color = Colors.white});
  final String text;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          // color: const Color.fromRGBO(137, 137, 137, 1),
          color: color,
          fontFamily: "Roboto",
          fontWeight: FontWeight.bold,
          fontSize: size),
    );
  }
}
