import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InputFieldGeneric extends StatelessWidget {
  final String label;
  final String hintText;
  final TextInputType keyboardType;
  final TextEditingController controller;
  final bool enabled; // Aggiungi il parametro 'enabled'
  final ValueChanged<String>? onChanged; // Aggiungi il parametro 'onChanged' che è opzionale

  const InputFieldGeneric({
    Key? key,
    required this.label,
    required this.hintText,
    required this.keyboardType,
    required this.controller, // Controller per il campo di input
    this.enabled = true, // Imposta di default come abilitato
    this.onChanged, // Parametro opzionale
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.0),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          enabled: enabled, // Usa il parametro 'enabled' per controllare l'interattività
          onChanged: onChanged, // Passa onChanged al TextField
          inputFormatters: [
            if (keyboardType == TextInputType.number)
              FilteringTextInputFormatter.digitsOnly, // Permette solo numeri
          ],
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: hintText,
          ),
        ),
        SizedBox(height: 16.0),
      ],
    );
  }
}
