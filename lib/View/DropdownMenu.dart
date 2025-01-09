import 'package:flutter/material.dart';

class DropdownMenuAlma extends StatelessWidget {
  const DropdownMenuAlma({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<String> options;
  final void Function(String? p1) onChanged;

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 976;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            textAlign: TextAlign.start,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: isSmallScreen ? 10 : 16),
          ),
        ),
        const SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(color: Colors.green),

          ),

          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: DropdownButton<String>(
            isExpanded: true,
            value: value,
            hint: Text('Select $label',style: TextStyle(fontSize: isSmallScreen ? 12 : 14),),
            onChanged: onChanged,
            items: options.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16.0),
      ],
    );
  }
}