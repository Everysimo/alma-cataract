import 'package:alma_calculator/Model/EyeFormModel.dart';
import 'package:alma_calculator/Model/ManufacturersIOLModel.dart';
import 'package:alma_calculator/Model/PatientFormModel.dart';
import 'package:alma_calculator/Model/SelectedEyeModel.dart';
import 'package:alma_calculator/Service/LoadManufacturersService.dart';
import 'package:alma_calculator/View/AlmaCalculatorStructureView.dart';
import 'package:alma_calculator/ViewModel/CalculationTableViewModel.dart';
import 'package:alma_calculator/ViewModel/EyeFormViewModel.dart';
import 'package:alma_calculator/ViewModel/ManufacturersViewModel.dart';
import 'package:alma_calculator/ViewModel/PatientDataViewModel.dart';
import 'package:alma_calculator/ViewModel/PdfViewModel.dart';
import 'package:alma_calculator/ViewModel/SelectedEyeViewModel.dart';
import 'package:alma_calculator/Utility/PDFGenerator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'Utility/ClassStructure/ViewModelFactory.dart';
import 'Utility/FileSaver/FileSaver.dart';

void main() {

  SelectedEyeModel selectedEyeModel = SelectedEyeModel(SelectedEye.RIGHT);
  EyeFormModel leftEyeFormModel = EyeFormModel();
  LoadManufacturersService loadManufacturersService =
      LoadManufacturersService(rootBundle, 'assets/json/lensData.json');
  ManufacturersIOLModel manufacturersIOLModel =
      ManufacturersIOLModel(loadManufacturersService);
  EyeFormViewModelFactory leftEyeFormModelFactory = EyeFormViewModelFactory(
      manufacturersIOLModel,
      formModel: leftEyeFormModel);
  EyeFormModel rightEyeFormModel = EyeFormModel();
  EyeFormViewModelFactory rightEyeFormModelFactory = EyeFormViewModelFactory(
      manufacturersIOLModel,
      formModel: rightEyeFormModel);
  BothEyeFormViewModelFactory bothEyeFormViewModelFactory =
      BothEyeFormViewModelFactory(
          leftEyeFormModelFactory, rightEyeFormModelFactory);
  SelectedEyeViewModelFactory drawViewModelFactory =
      SelectedEyeViewModelFactory(selectedEyeModel);

  PatientFormModel patientFormModel = PatientFormModel("", "");
  PatientDataViewModelFactory patientDataViewModelFactory =
      PatientDataViewModelFactory(patientFormModel);

  ManufacturersViewModelFactory manufacturersViewModelFactory =
      ManufacturersViewModelFactory(manufacturersIOLModel);

  PDFGenerator pdfGenerator = PDFGenerator();

  FileSaver fileSaver = FileSaver("IOL_Calculation.pdf");

  PdfViewModelFactory pdfViewModelFactory = PdfViewModelFactory(
      leftEyeFormModel,
      rightEyeFormModel,
      patientFormModel,
      pdfGenerator,
      fileSaver);

  CalculationTableViewModelFactory leftEyeCalculationTableViewModelFactory =
      CalculationTableViewModelFactory(leftEyeFormModel);
  CalculationTableViewModelFactory rigthEyeCalculationTableViewModelFactory =
      CalculationTableViewModelFactory(rightEyeFormModel);
  BothEyeCalculationTableViewModelFactory
      bothEyeCalculationTableViewModelFactory =
      BothEyeCalculationTableViewModelFactory(
          leftEyeCalculationTableViewModelFactory,
          rigthEyeCalculationTableViewModelFactory);
  runApp(MyApp(
    drawViewModelFactory: drawViewModelFactory,
    bothEyeFormViewModelFactory: bothEyeFormViewModelFactory,
    patientDataViewModelFactory: patientDataViewModelFactory,
    manufacturersViewModelFactory: manufacturersViewModelFactory,
    pdfViewModelFactory: pdfViewModelFactory,
    bothEyeCalculationTableViewModelFactory:
        bothEyeCalculationTableViewModelFactory,
  ));
  manufacturersIOLModel.loadManufacturers();
}

class MyApp extends StatelessWidget {
  const MyApp(
      {super.key,
      required this.drawViewModelFactory,
      required this.bothEyeFormViewModelFactory,
      required this.patientDataViewModelFactory,
      required this.manufacturersViewModelFactory,
      required this.pdfViewModelFactory,
      required this.bothEyeCalculationTableViewModelFactory});

  final SelectedEyeViewModelFactory drawViewModelFactory;
  final BothEyeFormViewModelFactory bothEyeFormViewModelFactory;
  final PatientDataViewModelFactory patientDataViewModelFactory;
  final ManufacturersViewModelFactory manufacturersViewModelFactory;
  final PdfViewModelFactory pdfViewModelFactory;
  final BothEyeCalculationTableViewModelFactory
      bothEyeCalculationTableViewModelFactory;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "ALMA",
      theme: ThemeData(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green, // Colore del bottone
          ),
        ),
      ),
      home: MultiProvider(
        providers: [
          Provider<ViewModelFactory<SelectedEyeViewModel>>(
              create: (BuildContext context) {
            return drawViewModelFactory;
          }),
          Provider<BothEyeFormViewModelFactory>(create: (BuildContext context) {
            return bothEyeFormViewModelFactory;
          }),
          Provider<ViewModelFactory<PatientDataViewModel>>(
              create: (BuildContext context) {
            return patientDataViewModelFactory;
          }),
          Provider<ViewModelFactory<ManufacturersViewModel>>(
              create: (BuildContext context) {
            return manufacturersViewModelFactory;
          }),
          Provider<ViewModelFactory<PdfViewModel>>(
              create: (BuildContext context) {
            return pdfViewModelFactory;
          }),
          Provider<BothEyeCalculationTableViewModelFactory>(create: (_){
            return bothEyeCalculationTableViewModelFactory;
          })
        ],
        child: const AlmaCalculatorStructureView(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
