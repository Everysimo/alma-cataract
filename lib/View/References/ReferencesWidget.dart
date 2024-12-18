import 'package:alma_calculator/View/References/ReferenceItem.dart';
import 'package:flutter/material.dart';

class ReferencesWidget extends StatelessWidget {
  const ReferencesWidget({super.key});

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
            Icons.library_books, // Icona di libri o riferimenti
            color: Colors.green, // Colore blu per l'icona
            size: 40.0, // Dimensione dell'icona
          ),
          const SizedBox(height: 8), // Distanza tra icona e titolo
          const Text(
            'References', // Titolo in grassetto
            style: TextStyle(
              color: Colors.green, // Colore blu
              fontWeight: FontWeight.bold,
              fontSize: 20.0,
            ),
          ),
          const SizedBox(height: 8), // Distanza tra il titolo e il contenuto
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              // Aggiunge lo scroll se il contenuto è lungo
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReferenceItem(
                    text:
                        'The R factor method (Paper 1) in some cases has led to an excessive myopic post-surgical error. To overcome this problem, Prof. Rosa et al. developed a new method, identified as ALxK...',
                    url:
                        'https://journals.healio.com/doi/abs/10.3928/1081-597X-20021101-09',
                  ),
                  SizedBox(height: 8),
                  ReferenceItem(
                    text:
                        'In 2020, Paper 3 proposed an update to the R Factor, called the Advanced Lens Measurement Approach (ALMA). This approach is a mixed theoretical–regression method...',
                    url:
                        'https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0237990',
                  ),
                  SizedBox(height: 8),
                  ReferenceItem(
                    text:
                        'In 2023, Paper 4 compared the ALMA method with six other no-history methods requiring only K and AL to function...',
                    url: 'https://www.mdpi.com/2077-0383/12/8/2890',
                  ),
                  SizedBox(height: 8),
                  ReferenceItem(
                    text:
                        'In Paper 5, published in 2024, an additional improvement of ALMA was proposed by analyzing 160 eyes...',
                    url: 'https://www.mdpi.com/2077-0383/13/17/5186',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16), // Distanza tra il contenuto e il bottone
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Chiudi il dialogo
            },
            child: const Text(
              'Close',
              style: TextStyle(
                color: Colors.green, // Colore blu per il bottone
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
