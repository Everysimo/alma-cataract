
import 'package:alma_calculator/View/Drawer/AlmaAppDrawerView.dart';
import 'package:alma_calculator/View/PatientInformationView.dart';
import 'package:alma_calculator/View/References/ReferencesWidget.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'Disclaimer/DisclaimerWidget.dart';
import 'EyesForms/EyesFormView.dart';
import 'PdfGeneration/PdfGeneratorButton.dart';

class AlmaCalculatorStructureView extends StatefulWidget {
  const AlmaCalculatorStructureView({super.key});

  @override
  State<AlmaCalculatorStructureView> createState() => _AlmaCalculatorStructureViewState();
}

class _AlmaCalculatorStructureViewState extends State<AlmaCalculatorStructureView> {
  @override
  void initState() {
    super.initState();
    checkDisclaimer(context);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    var isMobile = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'ALMACATARACT',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'powered by ',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                InkWell(
                  onTap: () => launch('https://www.commigo.it/'),
                  child: const Text(
                    'Commigo SRL',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: Colors.yellow,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
        leading: isMobile
            ? Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        )
            : null,
      ),
      drawer: isMobile ? const AlmaAppDrawerView() : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const PatientInformationView(),
            const SizedBox(height: 24),
            const EyesFormView(),
            const SizedBox(height: 32),
            const PdfGeneratorButton(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}


