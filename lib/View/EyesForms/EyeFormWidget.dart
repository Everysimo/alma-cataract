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

class EyeFormWidget
    extends ViewModelWidget2<ManufacturersViewModel, EyeFormViewModel> {
  final String title;
  final CalculationTableViewModelFactory calculationTableViewModelFactory;

  const EyeFormWidget(
      {super.key,
      super.factory,
      super.factory2,
      required this.title,
      required this.calculationTableViewModelFactory});

  @override
  Widget widgetToBuild(
      BuildContext context,
      ManufacturersViewModel manufacturersViewModel,
      EyeFormViewModel eyeFormViewModel) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Card(
        margin: const EdgeInsets.all(16.0),
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16.0),
                InputFieldGeneric(
                  label: 'AL (Axial Length)',
                  hintText: title,
                  keyboardType: TextInputType.number,
                  controller: eyeFormViewModel.al == null
                      ? TextEditingController(text: "")
                      : TextEditingController(text: eyeFormViewModel.al!),
                  onChanged: eyeFormViewModel.changeAl,
                ),
                InputFieldGeneric(
                  label: 'K1 (Flat Keratometry)',
                  hintText: title,
                  keyboardType: TextInputType.number,
                  controller: TextEditingController(text: eyeFormViewModel.k1),
                  onChanged: eyeFormViewModel.changeK1,
                ),
                InputFieldGeneric(
                  label: 'K2 (Steep Keratometry)',
                  hintText: title,
                  keyboardType: TextInputType.number,
                  controller: TextEditingController(text: eyeFormViewModel.k2),
                  onChanged: eyeFormViewModel.changeK2,
                ),
                ListenableBuilder(
                  listenable: eyeFormViewModel.k1AndK2Changed,
                  builder: (_, __) {
                    if (eyeFormViewModel.isK2lessThenK1) {
                      return const Padding(
                        padding: EdgeInsets.only(top: 8.0, bottom: 8.0),
                        child: Text(
                          "For IOL ALMA calculation K2 should not be less then K1!",
                          style: TextStyle(color: Colors.red, fontSize: 14),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),

                InputFieldGeneric(
                  label: 'Target RX',
                  hintText: title,
                  keyboardType: TextInputType.number,
                  controller: eyeFormViewModel.targetRx == null
                      ? TextEditingController(text: "")
                      : TextEditingController(text: eyeFormViewModel.targetRx!),
                  onChanged: eyeFormViewModel.changeTargetRx,
                ),

                const SizedBox(height: 16.0),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center
                    ,children: [
                  const Text(
                      "Select IOL",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                      textAlign: TextAlign.center,
                  ),
                  IconButton(
                    onPressed: () {
                      launchWebSiteUrl(IOLPowerInfoUrl);
                    },
                    tooltip: "IOL Database",
                    icon: const Icon(Icons.info_outline),
                    color: Colors.grey,
                    iconSize: height*0.025,
                  )
                ]),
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
                                    options:
                                        manufacturersViewModel.manufacturers,
                                    onChanged:
                                        eyeFormViewModel.changeManufacturer);
                              },
                            ),
                            ListenableBuilder(
                              listenable:
                                  eyeFormViewModel.modelAndManufacturerChanged,
                              builder: (BuildContext context, Widget? child) {
                                return DropdownMenuAlma(
                                    label: "IOL MODEL",
                                    value: eyeFormViewModel.model,
                                    options: eyeFormViewModel.manufacturer ==
                                            null
                                        ? []
                                        : manufacturersViewModel
                                            .modelsOfManufacturer(
                                                eyeFormViewModel.manufacturer!),
                                    onChanged: eyeFormViewModel.changeModel);
                              },
                            ),
                          ],
                        );
                      }
                    }),

                const SizedBox(height: 16.0),
                // Casella di testo per il valore del modello selezionato (non modificabile)
                ListenableBuilder(
                  builder: (BuildContext context, Widget? child) {
                    return InputFieldGeneric(
                      label: 'A constant',
                      hintText: 'Enter A constant',
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      // Permette numeri con decimali
                      controller: TextEditingController(
                          text: eyeFormViewModel.iolModelValue),
                      onChanged: eyeFormViewModel.changeIolModelValue,
                      enabled: true,
                    );
                  },
                  listenable: eyeFormViewModel.modelValueChanged,
                ),
                const SizedBox(height: 8.0),
                // Casella di testo per il valore modificato (modificabile)

                ListenableBuilder(
                  listenable: eyeFormViewModel.modelValueModifiedChanged,
                  builder: (BuildContext context, Widget? child) {
                    return InputFieldGeneric(
                      label: 'ALMA optimized A constant',
                      hintText: 'ALMA optimized A constant',
                      keyboardType: TextInputType.number,
                      controller: TextEditingController(
                          text: eyeFormViewModel.modifiedIolValue),
                      enabled: false, // Modificabile
                    );
                  },
                ),
                const SizedBox(height: 16.0),
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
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

                ElevatedButton(
                  onPressed: () {
                    if (eyeFormViewModel.tryCalculateResult()) return;

                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return const NoDataForCalculationAlert();
                      },
                    );
                    return;
                  },
                  //_calculateIOL(),
                  child: const Text(
                    'Calculate IOL Power',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16.0),
              ],
            )));
  }
}

Future<void> launchWebSiteUrl(Uri siteToLaunch) async {
  try {
    await launchUrl(siteToLaunch);
  }
  catch (err){
    log(err.toString());
  }
}

/*
class _EyeFormWidgetState extends State<EyeFormWidget> {
  double? selectedModelValue;
  TextEditingController _modelValueController = TextEditingController();
  TextEditingController _modifiedModelValueController = TextEditingController();
  bool _isManualInput = false; // Flag per gestire l'input manuale
  String? _selectedManufacturer;
  String? _selectedModel;
  String? _k2ErrorMessage; // Variabile per memorizzare l'errore
  String _calculatedResults = "";

  // Variabile per visualizzare la tabella
  Widget? _iolPowerTable;  // Variabile per memorizzare la tabella generata


  @override
  void dispose() {
    _modelValueController.dispose();
    _modifiedModelValueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.0),
            InputFieldGeneric(
              label: 'AL (Axial Length)',
              hintText: title,
              keyboardType: TextInputType.number,
              controller: alController,
            ),
            InputFieldGeneric(
              label: 'K1 (Flat Keratometry)',
              hintText: title,
              keyboardType: TextInputType.number,
              controller: k1Controller,
            ),
            InputFieldGeneric(
              label: 'K2 (Steep Keratometry)',
              hintText: title,
              keyboardType: TextInputType.number,
              controller: k2Controller,
              onChanged: (value) {
                setState(() {
                  double k2Value = double.tryParse(value) ?? 0.0; // Valore di K2
                  double k1Value = double.tryParse(k1Controller.text) ?? 0.0; // Valore di K1

                  // Controllo se K2 è minore di K1
                  if (k2Value < k1Value) {
                    _k2ErrorMessage = "It is recommended that K2 be greater than K1";
                  } else {
                    _k2ErrorMessage = null; // Nessun errore
                  }
                });
              },
            ),
            if (_k2ErrorMessage != null) // Mostra l'errore solo se esiste
              Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                child: Text(
                  _k2ErrorMessage!,
                  style: TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),
            InputFieldGeneric(
              label: 'Target RX',
              hintText: title,
              keyboardType: TextInputType.number,
              controller: targetRxController,
            ),
            SizedBox(height: 16.0),
            _buildDropdown(
              label: 'Manufacturer',
              value: _selectedManufacturer,
              options: manufacturers.keys.toList(),
              onChanged: (value) {
                setState(() {
                  _selectedManufacturer = value;
                  _selectedModel = null; // Reset IOL Model
                  _modelValueController.text = '0.0';
                  _modifiedModelValueController.text = '0.0';

                  manufacterAndIolModel.text = _selectedManufacturer ?? '';

                });
              },
            ),
            _buildDropdown(
              label: 'IOL Model',
              value: _selectedModel,
              options: _selectedManufacturer == null
                  ? []
                  : manufacturers[_selectedManufacturer] ?? [],
              onChanged// Funzione vuota se in modalità manuale
                  : (value) {
                setState(() {
                  _selectedModel = value;
                  selectedModelValue = modelValues[_selectedManufacturer]?[value];
                  _modelValueController.text = selectedModelValue?.toString() ?? '0.0';
                  _modifiedModelValueController.text = (selectedModelValue != null)
                      ? (selectedModelValue! - 1.3).toString()
                      : '0.0';
                  _isManualInput = false; // Reset flag

                  manufacterAndIolModel.text =
                  '${_selectedManufacturer ?? ''} - ${_selectedModel ?? ''}';
                });
              },
            ),
            SizedBox(height: 16.0),
            // Casella di testo per il valore del modello selezionato (non modificabile)
            InputFieldGeneric(
              label: 'IOL Model Value',
              hintText: 'Enter IOL model value',
              keyboardType: TextInputType.numberWithOptions(decimal: true), // Permette numeri con decimali
              controller: _modelValueController,
              enabled: true, // Assicurati che il campo sia sempre abilitato, indipendentemente dal flag
              onChanged: (value) {
                setState(() {
                  // Se non è manuale, aggiorniamo automaticamente i valori
                  if (!_isManualInput) {
                    _isManualInput = true; // Entriamo in modalità manuale
                    double modifiedValue = double.tryParse(value) ?? 0.0;
                    _modifiedModelValueController.text = (modifiedValue - 1.3).toString();

                    // Reset dei dropdown (se necessario)
                    _selectedManufacturer = null;
                    _selectedModel = null;
                  } else {
                    // Se è già manuale, aggiorna solo il valore modificato
                    double modifiedValue = double.tryParse(value) ?? 0.0;

                    _modifiedModelValueController.text = (modifiedValue - 1.3).toStringAsFixed(2);
                  }
                });
              },
            ),
            SizedBox(height: 8.0),
            // Casella di testo per il valore modificato (modificabile)
            InputFieldGeneric(
              label: 'Modified IOL Model Value',
              hintText: 'Modified IOL model value',
              keyboardType: TextInputType.number,
              controller: _modifiedModelValueController,
              enabled: true, // Modificabile
            ),
            SizedBox(height: 16.0),
            if (_calculatedResults.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only( bottom: 16.0),
                child: Text(
                  _calculatedResults,
                  style: TextStyle(fontSize: 16.0, color: Colors.black),
                  textAlign: TextAlign.left,
                ),
              ),

            ElevatedButton(
              onPressed: () => {}, //_calculateIOL(),
              child: Text(
                'Calculate IOL Power',
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 16.0),
            if (_iolPowerTable != null) _iolPowerTable!,

          ],
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> options,
    required void Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(color: Colors.black54),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.0),
          child: DropdownButton<String>(
            isExpanded: true,
            value: value,
            hint: Text('Select $label'),
            onChanged: onChanged,
            items: options.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 16.0),
      ],
    );
  }



// Funzione per generare la tabella IOL Power
//----------FINE GENERAZIONE TABELLA-----------//


}


_buildDropdown(
              label: 'Manufacturer',
              value: _selectedManufacturer,
              options: manufacturers.keys.toList(),
              onChanged: (value) {
                setState(() {
                  _selectedManufacturer = value;
                  _selectedModel = null; // Reset IOL Model
                  _modelValueController.text = '0.0';
                  _modifiedModelValueController.text = '0.0';

                  manufacterAndIolModel.text =
                      _selectedManufacturer ?? '';
                });
              },
            ),
            _buildDropdown(
              label: 'IOL Model',
              value: _selectedModel,
              options: _selectedManufacturer == null
                  ? []
                  : manufacturers[_selectedManufacturer] ?? [],
              onChanged // Funzione vuota se in modalità manuale
                  : (value) {
                setState(() {
                  _selectedModel = value;
                  selectedModelValue =
                      modelValues[_selectedManufacturer]?[value];
                  _modelValueController.text =
                      selectedModelValue?.toString() ?? '0.0';
                  _modifiedModelValueController.text =
                      (selectedModelValue != null)
                          ? (selectedModelValue! - 1.3).toString()
                          : '0.0';
                  _isManualInput = false; // Reset flag

                  manufacterAndIolModel.text =
                      '${_selectedManufacturer ?? ''} - ${_selectedModel ?? ''}';
                });
              },
            ),

*/
