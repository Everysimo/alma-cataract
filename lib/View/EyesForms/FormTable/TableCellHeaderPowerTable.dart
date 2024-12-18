import 'package:flutter/material.dart';

class TableCellHeaderPowerTable extends StatelessWidget {
  const TableCellHeaderPowerTable({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return TableCell(
      child: Container(
        color: Colors.green,
        // Colore di sfondo verde
        alignment: Alignment.center,
        // Allinea il testo al centro
        padding: const EdgeInsets.all(12.0),
        // Aggiungi un po' di padding
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white, // Colore del testo bianco
            fontWeight: FontWeight.bold,
            fontSize: 16.0,
          ),
        ),
      ),
    );
  }
}
