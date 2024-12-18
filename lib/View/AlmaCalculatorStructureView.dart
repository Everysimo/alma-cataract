
import 'package:alma_calculator/View/Drawer/AlmaAppDrawerView.dart';
import 'package:alma_calculator/View/PatientInformationView.dart';
import 'package:alma_calculator/View/References/ReferencesWidget.dart';
import 'package:flutter/material.dart';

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
    // Mostra il disclaimer all'avvio
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        barrierDismissible: false, // Previene la chiusura accidentale del popup
        builder: (context) => const DisclaimerWidget(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    var isMobile = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'IOL Power Calculation',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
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
            Builder(
              builder: (context) {
                return ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return const ReferencesWidget();
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: const Text(
                    'Show References',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


