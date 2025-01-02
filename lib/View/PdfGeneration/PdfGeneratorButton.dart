import 'package:alma_calculator/Utility/ClassStructure/ViewModelWidget.dart';
import 'package:alma_calculator/View/PdfGeneration/PdfErrorAlert.dart';
import 'package:alma_calculator/ViewModel/PdfViewModel.dart';
import 'package:flutter/material.dart';

class PdfGeneratorButton extends ViewModelWidget<PdfViewModel> {
  const PdfGeneratorButton({
    super.key,
  });



  @override
  Widget widgetToBuild(BuildContext context, PdfViewModel viewModel) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return ElevatedButton(
      onPressed: () {
        if(!viewModel.isPdfGenerable())
          {
            showDialog(context: context, builder: (_,) {
              return const PdfErrorAlert();
            });
            return;
          }
        viewModel.generatePdf();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        minimumSize: Size(width * 0.9, height * 0.06),
      ),
      child: const Text(
        'Generate PDF',
        style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white),
      ),
    );
  }
}