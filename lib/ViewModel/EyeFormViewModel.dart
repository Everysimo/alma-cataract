import 'package:alma_calculator/Data/CalculationData.dart';
import 'package:alma_calculator/Model/EyeFormModel.dart';
import 'package:alma_calculator/Model/ManufacturersIOLModel.dart';
import 'package:alma_calculator/Utility/AlmaCalculator.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelFactory.dart';
import 'package:alma_calculator/Utility/LoadingValueNotifier.dart';
import 'package:alma_calculator/Utility/StoppableNotifier.dart';

class EyeFormViewModel extends ViewModel {
  final EyeFormModel formModel;
  final ManufacturersIOLModel manufacturersIOLModel;

  final StoppableNotifier k1AndK2Changed = StoppableNotifier();
  final StoppableNotifier manufacturedChanged = StoppableNotifier();
  final StoppableNotifier modelChanged = StoppableNotifier();
  final StoppableNotifier modelValueChanged = StoppableNotifier();
  final StoppableNotifier modelValueModifiedChanged = StoppableNotifier();
  final StoppableNotifier modelAndManufacturerChanged = StoppableNotifier();
  final StoppableNotifier iolAlmaResultChanged = StoppableNotifier();


  EyeFormViewModel(this.formModel, this.manufacturersIOLModel) {
    formModel.k1.addListener(k1AndK2Changed.notifyListeners);
    formModel.k2.addListener(k1AndK2Changed.notifyListeners);
    formModel.manufacturer.addListener(manufacturedChanged.notifyListeners);
    formModel.manufacturer.addListener(
        modelAndManufacturerChanged.notifyListeners);
    formModel.iolModel.addListener(modelChanged.notifyListeners);
    formModel.iolModel.addListener(modelAndManufacturerChanged.notifyListeners);
    formModel.iolModelValue.addListener(modelValueChanged.notifyListeners);
    formModel.iolModelValue.addListener(
        modelValueModifiedChanged.notifyListeners);
    formModel.calculationData.addListener(iolAlmaResultChanged.notifyListeners);
  }

  @override
  void dispose() {
    formModel.k1.removeListener(k1AndK2Changed.notifyListeners);
    formModel.k2.removeListener(k1AndK2Changed.notifyListeners);
    formModel.manufacturer.removeListener(manufacturedChanged.notifyListeners);
    formModel.manufacturer.removeListener(
        modelAndManufacturerChanged.notifyListeners);
    formModel.iolModel.removeListener(modelChanged.notifyListeners);
    formModel.iolModel.removeListener(
        modelAndManufacturerChanged.notifyListeners);
    formModel.iolModelValue.removeListener(modelValueChanged.notifyListeners);
    formModel.iolModelValue.removeListener(
        modelValueModifiedChanged.notifyListeners);
    formModel.calculationData.removeListener(iolAlmaResultChanged.notifyListeners);
  }

  void changeAl(String text) {
    double? al = double.tryParse(text);
    formModel.al.value = al;
  }

  String? get al {
    if (formModel.al.value == null) {
      return null;
    }
    return formModel.al.value.toString();
  }


  void changeK1(String text) {
    double? k1 = double.tryParse(text);
    formModel.k1.value = k1;
  }

  String? get k1 {
    if (formModel.k1.value == null) return null;
    return formModel.k1.value.toString();
  }


  void changeK2(String text) {
    double? k2 = double.tryParse(text);
    formModel.k2.value = k2;
  }

  String? get k2 {
    if (formModel.k2.value == null) return null;
    return formModel.k2.value.toString();
  }


  void changeTargetRx(String text) {
    double? targetRx = double.tryParse(text);
    formModel.targetRx.value = targetRx;
  }

  String? get targetRx {
    if (formModel.targetRx.value == null) return null;
    return formModel.targetRx.value.toString();
  }


  void changeManufacturer(String? text) {
    formModel.manufacturer.value = text;
    formModel.iolModel.value = null;
  }

  String? get manufacturer => formModel.manufacturer.value;

  void changeModel(String? text) {
    formModel.iolModel.value = text;
    if (formModel.iolModel.value == null) return;
    if (manufacturersIOLModel.manufacturersMap.loadingState.value !=
        LoadingState.LOADED) return;
    var manMap = manufacturersIOLModel
        .manufacturersMap.value![formModel.manufacturer.value];
    if (manMap == null) return;
    double? value = manMap[text];
    formModel.iolModelValue.value = value;
  }

  String? get model => formModel.iolModel.value;


  void changeIolModelValue(String text) {
    double? iolModelValue = double.tryParse(text);
    modelValueChanged.stop();
    formModel.iolModelValue.value = iolModelValue;
    modelValueChanged.start();
    formModel.manufacturer.value = null;
    formModel.iolModel.value = null;
  }

  String? get iolModelValue {
    if (formModel.iolModelValue.value == null) return null;
    return formModel.iolModelValue.value.toString();
  }


  bool tryCalculateResult() {
    if (formModel.al.value == null || formModel.k1.value == null ||
        formModel.k2.value == null || formModel.targetRx.value == null ||
        formModel.iolModelValue.value == null) return false;
      double aConstant = formModel.iolModelValue.value! - 1.3;
      double result = AlmaCalculator.calculateIOL(formModel.al.value!,formModel.k1.value!,formModel.k2.value!,formModel.targetRx.value!,aConstant);
    formModel.calculationData.value = CalculationData(formModel.k1.value!, formModel.al.value!, formModel.k2.value!, formModel.targetRx.value!, aConstant, result);
    return true;
  }

  CalculationData? get iolResult {
    return formModel.calculationData.value;
  }


  String? get modifiedIolValue {
    if (formModel.iolModelValue.value == null) {
      return null;
    }
    return (formModel.iolModelValue.value! - 1.3).toString();
  }

  bool get isK2lessThenK1 {
    if (formModel.k1.value == null || formModel.k2.value == null) return false;
    return formModel.k2.value! < formModel.k1.value!;
  }

}

class EyeFormViewModelFactory extends ViewModelFactory<EyeFormViewModel> {
  final EyeFormModel formModel;
  final ManufacturersIOLModel manufacturersIOLModel;

  EyeFormViewModelFactory(this.manufacturersIOLModel,
      {required this.formModel});


  @override
  EyeFormViewModel createViewModel() {
    return EyeFormViewModel(formModel, manufacturersIOLModel);
  }
}

class BothEyeFormViewModelFactory {
  final EyeFormViewModelFactory leftEyeFactory;
  final EyeFormViewModelFactory rightEyeFactory;

  BothEyeFormViewModelFactory(this.leftEyeFactory, this.rightEyeFactory);
}
