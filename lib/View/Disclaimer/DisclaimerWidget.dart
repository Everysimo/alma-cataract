import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:alma_calculator/Utility/BasicWidgets/CommonBasicWidget.dart';

class DisclaimerWidget extends StatefulWidget {
  const DisclaimerWidget({Key? key}) : super(key: key);

  @override
  State<DisclaimerWidget> createState() => _DisclaimerWidgetState();
}

void checkDisclaimer(BuildContext context) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool? accepted = prefs.getBool("disclaimerAccepted");

  if (accepted != true) {
    showDialog(
      context: context,
      barrierDismissible: false, // Impedisce di chiudere il dialogo toccando fuori
      builder: (context) => const DisclaimerWidget(),
    );
  }
}


class _DisclaimerWidgetState extends State<DisclaimerWidget> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return AlertDialog(
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.green,
                size: 40.0,
              ),
              const SizedBox(height: 8),
              const Text(
                'Disclaimer',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0,
                ),
              ),
              const Text(
                'Terms and conditions',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.0,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width*0.05, vertical: height*0.02),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'The Advanced Lens Measurement Approach (ALMA) online calculator is designed to calculate IOL Power in case of post myopic photorefractive keratectomy (PRK) or myopic laser-assisted in situ keratomileusis (LASIK).',
                        style: TextStyle(fontSize: 12.0),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'It should be used in conjunction with comprehensive ophthalmological examination and appropriate biometry. The user is solely responsible for the treatment of his or her patient. The authors of these formulas and this website assume no responsibility for the clinical outcomes of any given patient. The user assumes all risks and responsibilities when using the ALMA calculator for IOL power selection.',
                        style: TextStyle(fontSize: 12.0),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'The ALMA method is published in literature and freely accessible to everyone.',
                        style: TextStyle(fontSize: 12.0),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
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
              const SizedBox(height: 16),
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: width*0.05, vertical: height*0.02),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: _isChecked,
                      onChanged: (value) {
                        setState(() {
                          _isChecked = value!;
                        });
                      },
                    ),
                    const Expanded(
                      child: Text(
                        'I have read the terms and conditions, understand and accept them.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isChecked
                    ? () async {
                  SharedPreferences prefs =
                  await SharedPreferences.getInstance();
                  await prefs.setBool("disclaimerAccepted", true);

                  Navigator.of(context).pop(); // Chiude il dialogo
                }
                    : null, // Disabilita il bottone se la checkbox non è selezionata
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(width * 0.7, height * 0.06),
                  backgroundColor:
                  _isChecked ? Colors.green : Colors.grey, // Colore dinamico
                  padding:
                  EdgeInsets.symmetric(horizontal: width*0.1, vertical: height*0.02),
                ),
                child: const Text(
                  'Accept',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
