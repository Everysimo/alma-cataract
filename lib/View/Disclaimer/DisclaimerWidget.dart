import 'package:flutter/material.dart';

class DisclaimerWidget extends StatelessWidget {
  const DisclaimerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: double.maxFinite, // Occupa tutta la larghezza disponibile
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning_amber_rounded, // Icona di avviso
                color: Colors.green, // Colore rosso per l'icona
                size: 40.0, // Dimensione dell'icona
              ),
              const SizedBox(height: 8), // Distanza tra icona e titolo
              const Text(
                'Disclaimer', // Titolo in grassetto
                style: TextStyle(
                  color: Colors.green, // Colore rosso
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0,
                ),
              ),
              const SizedBox(height: 8), // Distanza tra il titolo e il contenuto
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'The Advanced Lens Measurement Approach (ALMA) online calculator is designed to calculate IOL Power in case of post myopic photorefractive keratectomy (PRK) or myopic laser-assisted in situ keratomileusis (LASIK).',
                        style: TextStyle(fontSize: 14.0),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'It should be used in conjunction with comprehensive ophthalmological examination and appropriate biometry. The user is solely responsible for the treatment of his or her patient. The authors of these formulas and this website assume no responsibility for the clinical outcomes of any given patient. The user assumes all risks and responsibilities when using the ALMA calculator for IOL power selection.',
                        style: TextStyle(fontSize: 14.0),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'The ALMA method is published in literature and freely accessible to everyone.',
                        style: TextStyle(fontSize: 14.0),
                      ),
                      SizedBox(height: 16),
                      Center( // Centra il blocco
                        child: Column(
                          children: [
                            Text(
                              'To contact ALMA developers:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.0,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Prof. Nicola Rosa ',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  TextSpan(
                                    text: '(nrosa@unisa.it)',
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 4),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Prof. Maddalena De Bernardo ',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  TextSpan(
                                    text: '(mdebernardo@unisa.it)',
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 4),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Dr. Ferdinando Cione ',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  TextSpan(
                                    text: '(fcione@unisa.it)',
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16), // Distanza tra il contenuto e il bottone
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Chiude il dialogo
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, // Sfondo verde
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: const Text(
                  'Accept',
                  style: TextStyle(
                    color: Colors.white, // Testo bianco
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                  ),
                ),
              ),
              const SizedBox(height: 16), // Distanza tra il contenuto e il bottone
            ],
          ),
        ),
      ),
    );
  }
}
