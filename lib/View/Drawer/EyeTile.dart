import 'package:flutter/material.dart';

class EyeTile extends StatelessWidget {
  const EyeTile({
    super.key, required this.isSelected, required this.onTap, required this.eyeDirection,
  });
  final String eyeDirection;
  final bool isSelected;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? Colors.white : Colors.green,
      child: ListTile(
        title: Text(
          '$eyeDirection Eye',
          style: TextStyle(
              color: isSelected
                  ? Colors.green
                  : Colors.white,
              fontSize: 23),
        ),
        tileColor: isSelected
            ? Colors.white
            : null,
        selected: isSelected,
        onTap: onTap, // Passa all'Left Eye
      ),
    );
  }
}