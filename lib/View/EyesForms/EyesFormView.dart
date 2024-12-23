import 'package:alma_calculator/Model/SelectedEyeModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelWidget.dart';
import 'package:alma_calculator/ViewModel/CalculationTableViewModel.dart';
import 'package:alma_calculator/ViewModel/EyeFormViewModel.dart';
import 'package:alma_calculator/ViewModel/SelectedEyeViewModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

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
        var isMobile = MediaQuery.of(context).size.width < 600;
        var leftEyeForm = EyeFormWidget(
          key: const Key("Left Eye"),
          title: 'Left Eye',
          factory2: bothEyeFactory.leftEyeFactory,
          calculationTableViewModelFactory: bothEyeFactoryTable.leftEye,
        );
        var rightEyeForm = EyeFormWidget(
          key: const Key("Right Eye"),
          title: 'Right Eye',
          factory2: bothEyeFactory.rightEyeFactory,
          calculationTableViewModelFactory: bothEyeFactoryTable.rightEye,
        );
        return isMobile
            ? Center(
                child: selectedEyeViewModel.selectedEye == SelectedEye.RIGHT
                    ? rightEyeForm
                    : leftEyeForm,
              )
            : Row(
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
