import 'package:alma_calculator/Data/TableRowData.dart';
import 'package:alma_calculator/Model/EyeFormModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelFactory.dart';
import 'package:alma_calculator/Utility/TableDataCreator.dart';

class CalculationTableViewModel extends ViewModel {
  final EyeFormModel eyeFormModel;

  CalculationTableViewModel(this.eyeFormModel);

  List<TableRowData> getTableData() {
    if (eyeFormModel.calculationData.value == null) return List.empty();
    return TableDataCreator.createTableRows(eyeFormModel.calculationData.value!);
  }

  @override
  void dispose() {
  }
}

class CalculationTableViewModelFactory
    extends ViewModelFactory<CalculationTableViewModel> {
  final EyeFormModel eyeFormModel;

  CalculationTableViewModelFactory(this.eyeFormModel);

  @override
  CalculationTableViewModel createViewModel() {
    return CalculationTableViewModel(eyeFormModel);
  }
}

class BothEyeCalculationTableViewModelFactory{
  final CalculationTableViewModelFactory leftEye;
  final CalculationTableViewModelFactory rightEye;

  BothEyeCalculationTableViewModelFactory(this.leftEye, this.rightEye);
}
