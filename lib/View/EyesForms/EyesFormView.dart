import 'package:alma_calculator/Model/SelectedEyeModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelWidget.dart';
import 'package:alma_calculator/ViewModel/CalculationTableViewModel.dart';
import 'package:alma_calculator/ViewModel/EyeFormViewModel.dart';
import 'package:alma_calculator/ViewModel/SelectedEyeViewModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

import 'EyeFormWidget.dart';

class EyesFormView extends ViewModelWidget<SelectedEyeViewModel> {
  const EyesFormView({super.key});

  @override
  Widget widgetToBuild(
      BuildContext context, SelectedEyeViewModel selectedEyeViewModel) {
    var bothEyeFactory = context.read<BothEyeFormViewModelFactory>();
    var bothEyeFactoryTable =
        context.read<BothEyeCalculationTableViewModelFactory>();

    return ListenableBuilder(
      listenable: selectedEyeViewModel.selectedEyeChanged,
      builder: (BuildContext context, Widget? child) {
        var isMobile = MediaQuery.of(context).size.width < 800;
        var leftEyeForm = EyeFormWidget(
          icons: [Icon(SolarIconsOutline.eyeClosed),Icon(SolarIconsOutline.eye)],
          key: const Key("Left Eye"),
          title: 'Left Eye',
          factory2: bothEyeFactory.leftEyeFactory,
          calculationTableViewModelFactory: bothEyeFactoryTable.leftEye,
        );
        var rightEyeForm = EyeFormWidget(
          icons: [Icon(SolarIconsOutline.eye),Icon(SolarIconsOutline.eyeClosed)],
          key: const Key("Right Eye"),
          title: 'Right Eye',
          factory2: bothEyeFactory.rightEyeFactory,
          calculationTableViewModelFactory: bothEyeFactoryTable.rightEye,
        );
        return isMobile
            ? Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              selectedEyeViewModel.changeEye(SelectedEye.LEFT);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              decoration: BoxDecoration(
                                border: selectedEyeViewModel.selectedEye !=
                                    SelectedEye.LEFT
                                    ? Border.all(color: Colors.green.shade300)
                                    : Border.all(color: Colors.green),
                                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(5),topLeft: Radius.circular(5)),
                                color: selectedEyeViewModel.selectedEye ==
                                        SelectedEye.LEFT
                                    ? Colors.green
                                    : Colors.white,
                                boxShadow: selectedEyeViewModel.selectedEye ==
                                        SelectedEye.LEFT
                                    ? [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.3),
                                          offset: const Offset(0, 8),
                                          // Simula l'ombra interna
                                          blurRadius: 4,
                                          spreadRadius:
                                              -4, // Limita l'ombra ai bordi
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Center(
                                child: Text(
                                  "Left Eye",
                                  style: TextStyle(
                                    color: selectedEyeViewModel.selectedEye ==
                                            SelectedEye.LEFT
                                        ? Colors.white
                                        : Colors.green,
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              selectedEyeViewModel.changeEye(SelectedEye.RIGHT);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              decoration: BoxDecoration(
                                border: selectedEyeViewModel.selectedEye !=
                                        SelectedEye.RIGHT
                                    ? Border.all(color: Colors.green.shade300)
                                    : Border.all(color: Colors.green),
                                borderRadius: BorderRadius.only(bottomRight: Radius.circular(5),topRight: Radius.circular(5)),
                                color: selectedEyeViewModel.selectedEye ==
                                        SelectedEye.RIGHT
                                    ? Colors.green
                                    : Colors.white,
                                boxShadow: selectedEyeViewModel.selectedEye ==
                                        SelectedEye.RIGHT
                                    ? [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.3),
                                          offset: const Offset(0, 8),
                                          // Simula l'ombra interna
                                          blurRadius: 4,
                                          spreadRadius:
                                              -4, // Limita l'ombra ai bordi
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Center(
                                child: Text(
                                  "Right Eye",
                                  style: TextStyle(
                                    color: selectedEyeViewModel.selectedEye ==
                                            SelectedEye.RIGHT
                                        ? Colors.white
                                        : Colors.green,
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: selectedEyeViewModel.selectedEye == SelectedEye.RIGHT
                        ? rightEyeForm
                        : leftEyeForm,
                  ),
                ],
              )
            : Row(
          crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: rightEyeForm,
                  ),
                  Expanded(
                    child: leftEyeForm,
                  ),
                ],
              );
      },
    );
  }
}
