import 'package:flutter/material.dart';

class TableCellPowerTable extends StatelessWidget {
  const TableCellPowerTable({
    super.key,
    required this.isHighlighted,
    required this.text,
  });

  final bool isHighlighted;
  final String text;

  @override
  Widget build(BuildContext context) {
    return TableCell(
      child: Container(
        padding: const EdgeInsets.all(8.0),
        color: isHighlighted ? Colors.yellow : Colors.transparent,
        // Evidenzia se corrisponde al valore arrotondato
        alignment: Alignment.center,
        // Allinea il testo al centro
        child: Text(text),
      ),
    );
  }
}
