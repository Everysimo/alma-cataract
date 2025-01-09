import 'dart:developer';

import 'package:alma_calculator/Utility/ClassStructure/ViewModelWidget.dart';
import 'package:alma_calculator/Utility/LoadingValueNotifier.dart';
import 'package:alma_calculator/View/EyesForms/FormTable/IOLPowerTable.dart';
import 'package:alma_calculator/View/LinkText.dart';
import 'package:alma_calculator/ViewModel/CalculationTableViewModel.dart';
import 'package:alma_calculator/ViewModel/EyeFormViewModel.dart';
import 'package:alma_calculator/ViewModel/ManufacturersViewModel.dart';
import 'package:alma_calculator/widget/InputFieldGeneric.dart';
import 'package:alma_calculator/View/DropdownMenu.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'NoDataForCalculationAlert.dart';

final Uri IOLPowerInfoUrl = Uri.parse("https://iolcon.org/lensesTable.php");

class EyeFormWidget extends ViewModelWidget2<ManufacturersViewModel, EyeFormViewModel> {
  final String title;
  final CalculationTableViewModelFactory calculationTableViewModelFactory;

  const EyeFormWidget({
    super.key,
    super.factory,
    super.factory2,
    required this.title,
    required this.calculationTableViewModelFactory,
  });

  @override
  Widget widgetToBuild(
      BuildContext context,
      ManufacturersViewModel manufacturersViewModel,
      EyeFormViewModel eyeFormViewModel) {

    eyeFormViewModel.changeTargetRx("0");

    return SingleChildScrollView(
      child: Card(
        margin: const EdgeInsets.all(16.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Allinea verticalmente al centro
            crossAxisAlignment: CrossAxisAlignment.center, // Allinea orizzontalmente al centro
            mainAxisSize: MainAxisSize.min, // Adatta la dimensione della colonna ai figli
            children: [
              Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
              const SizedBox(height: 24.0),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    alignment: WrapAlignment.start,
                    children: [
                      SizedBox(
                        width: constraints.maxWidth / 2 - 16.0,
                        child: InputFieldGeneric(
                          label: 'AL (Axial Length)',
                          hintText: 'Enter Axial Length ',
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          controller: TextEditingController(text: eyeFormViewModel.al ?? ''),
                          onChanged: eyeFormViewModel.changeAl,
                        ),
                      ),
                      SizedBox(
                        width: constraints.maxWidth / 2 - 16.0,
                        child: InputFieldGeneric(
                          label: 'Target RX (Refraction)',
                          hintText: 'Enter Target Refraction',
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          controller: TextEditingController(text: eyeFormViewModel.targetRx ?? ''),
                          onChanged: eyeFormViewModel.changeTargetRx,
                        ),
                      ),
                      SizedBox(
                        width: constraints.maxWidth / 2 - 16.0,
                        child: InputFieldGeneric(
                          label: 'K1 (Flat Keratometry)',
                          hintText: 'Enter Flat Keratometry ',
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          controller: TextEditingController(text: eyeFormViewModel.k1),
                          onChanged: eyeFormViewModel.changeK1,
                        ),
                      ),
                      SizedBox(
                        width: constraints.maxWidth / 2 - 16.0,
                        child: InputFieldGeneric(
                          label: 'K2 (Steep Keratometry)',
                          hintText: 'Enter Steep Keratometry',
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          controller: TextEditingController(text: eyeFormViewModel.k2),
                          onChanged: eyeFormViewModel.changeK2,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text(
                        "Select IOL",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          launchWebSiteUrl(IOLPowerInfoUrl);
                        },
                        tooltip: "IOL Database",
                        icon: const Icon(Icons.info_outline),
                        color: Colors.grey,
                      ),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 16.0),
              ListenableBuilder(
                listenable: manufacturersViewModel.loadingStateChanged,
                builder: (BuildContext context, Widget? child) {
                  if (manufacturersViewModel.loadingState ==
                      LoadingState.LOADING) {
                    return const Text("data is loading");
                  } else {
                    return Column(
                      children: [
                        ListenableBuilder(
                          listenable: eyeFormViewModel.manufacturedChanged,
                          builder: (BuildContext context, Widget? child) {
                            return DropdownMenuAlma(
                              label: "Manufacturer",
                              value: eyeFormViewModel.manufacturer,
                              options: manufacturersViewModel.manufacturers,
                              onChanged: eyeFormViewModel.changeManufacturer,
                            );
                          },
                        ),
                        const SizedBox(height: 16.0),
                        ListenableBuilder(
                          listenable:
                          eyeFormViewModel.modelAndManufacturerChanged,
                          builder: (BuildContext context, Widget? child) {
                            return DropdownMenuAlma(
                              label: "IOL Model",
                              value: eyeFormViewModel.model,
                              options: eyeFormViewModel.manufacturer != null
                                  ? manufacturersViewModel.modelsOfManufacturer(
                                  eyeFormViewModel.manufacturer!)
                                  : [],
                              onChanged: eyeFormViewModel.changeModel,
                            );
                          },
                        ),
                      ],
                    );
                  }
                },
              ),
              const SizedBox(height: 16.0),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    alignment: WrapAlignment.start,
                    children: [
                      ListenableBuilder(
                        listenable: eyeFormViewModel.modelValueChanged,
                        builder: (BuildContext context, Widget? child) {
                          return SizedBox(
                            width: constraints.maxWidth / 2 - 16.0,
                            child: InputFieldGeneric(
                              label: '\"A\" constant',
                              hintText: 'Enter \"A\" constant',
                              keyboardType:
                              const TextInputType.numberWithOptions(decimal: true),
                              controller: TextEditingController(
                                  text: eyeFormViewModel.iolModelValue ?? ''),
                              onChanged: eyeFormViewModel.changeIolModelValue,
                              enabled: true,
                            ),
                          );
                        },
                      ),
                      ListenableBuilder(
                        listenable: eyeFormViewModel.modelValueModifiedChanged,
                        builder: (BuildContext context, Widget? child) {
                          return SizedBox(
                            width: constraints.maxWidth / 2 - 16.0,
                            child: InputFieldGeneric(
                              label: 'ALMA optimized \"A\"',
                              hintText: 'ALMA optimized \"A\"',
                              keyboardType: TextInputType.number,
                              controller: TextEditingController(
                                  text: eyeFormViewModel.modifiedIolValue ?? ''),
                              enabled: false,
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24.0),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Center(
                    child: SizedBox(
                      width: constraints.maxWidth * 0.9, // Regola la larghezza relativa al contenitore
                      child: ElevatedButton(
                        onPressed: () {
                          if (eyeFormViewModel.tryCalculateResult()) return;
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return const NoDataForCalculationAlert();
                            },
                          );
                        },
                        child: const Text(
                          'Calculate IOL Power',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: ListenableBuilder(
                  listenable: eyeFormViewModel.iolAlmaResultChanged,
                  builder: (BuildContext context, Widget? child) {
                    String result = eyeFormViewModel.iolResult == null
                        ? ""
                        : eyeFormViewModel.iolResult!.toPrintableString();
                    return Column(
                      children: [
                        Text(
                          result,
                          style: const TextStyle(
                              fontSize: 16.0, color: Colors.black),
                          textAlign: TextAlign.left,
                        ),
                        if (eyeFormViewModel.iolResult != null)
                          IOLPowerTable(
                            factory: calculationTableViewModelFactory,
                            eyeName: title,
                            modelName: eyeFormViewModel.model,
                          )
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> launchWebSiteUrl(Uri siteToLaunch) async {
  try {
    await launchUrl(siteToLaunch);
  } catch (err) {
    log(err.toString());
  }
}
