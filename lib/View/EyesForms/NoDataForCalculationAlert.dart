import 'package:flutter/material.dart';

class NoDataForCalculationAlert extends StatelessWidget {
  const NoDataForCalculationAlert({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.warning_amber_rounded,  // Icona di pericolo
            color: Colors.red,             // Colore rosso per il triangolo
            size: 40.0,                    // Dimensione dell'icona
          ),
          const SizedBox(height: 8),            // Distanza tra icona e titolo
          const Text(
            'Error',                     // Titolo in grassetto
            style: TextStyle(
              color: Colors.red,          // Colore rosso
              fontWeight: FontWeight.bold,
              fontSize: 20.0,
            ),
          ),
          const SizedBox(height: 8),            // Distanza tra il titolo e il messaggio
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'You cannot perform the calculation because some values are missing. Be sure to enter all the required values.',
              textAlign: TextAlign.center,  // Centra il testo
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 16),           // Distanza tra il messaggio e il bottone
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Chiudi il dialogo
            },
            child: const Text(
              'OK',
              style: TextStyle(
                color: Colors.blue,       // Colore blu per il bottone
                fontWeight: FontWeight.bold,
                fontSize: 16.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}