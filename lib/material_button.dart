import 'package:flutter/material.dart';

class CustomMaterialButton extends StatelessWidget {
  final String buttonText;
  final GestureTapCallback? buttonFunction;
  const CustomMaterialButton(
      {super.key, required this.buttonFunction, required this.buttonText});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: buttonFunction,
      child: Container(
        margin: const EdgeInsets.all(5),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: Colors.blueAccent, borderRadius: BorderRadius.circular(5)),
        child: Text(buttonText,
            style: const TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }
}
