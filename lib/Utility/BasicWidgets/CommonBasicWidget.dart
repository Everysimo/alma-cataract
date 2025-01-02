import 'package:flutter/material.dart';

abstract class CommonButton extends StatefulWidget {
  CommonButton(
      {super.key,
      required this.title,
      required this.onPressed,
      required this.btnWidth,
      required this.btnHeight});

  String title;
  VoidCallback onPressed;
  double btnWidth;
  double btnHeight;

  @override
  State<CommonButton> createState() => _CommonButtonState();
}

class _CommonButtonState extends State<CommonButton> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final textTheme = Theme.of(context).textTheme;

    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(
          minimumSize: Size(width * widget.btnWidth, height * widget.btnHeight),
          backgroundColor: Colors.green),
      child: Text(widget.title, style: textTheme.displaySmall),
    );
  }
}