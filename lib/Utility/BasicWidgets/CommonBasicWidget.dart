import 'package:alma_calculator/utils/colors.dart';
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

TextField CustomWhiteTextField(TextTheme textTheme,
    TextEditingController controller, String hintText, bool readonly, IconData icon,Function(String)? onChanged) {
  return TextField(
    readOnly: readonly,
    controller: controller,
    onChanged: onChanged,
    decoration: InputDecoration(
      prefixIcon: Icon(icon,color: green,),
        hintText: hintText,
        hintStyle: textTheme.bodySmall!.copyWith(color: Colors.black),
        fillColor: white,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.lightGreen),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.green),
        )),
  );
}