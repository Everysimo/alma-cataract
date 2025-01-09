import 'package:alma_calculator/Model/SelectedEyeModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelFactory.dart';
import 'package:alma_calculator/Utility/StoppableNotifier.dart';

import '../Utility/ClassStructure/ViewModel.dart';

class SelectedEyeViewModel extends ViewModel {
  final SelectedEyeModel _selectedEyeModel;

  final StoppableNotifier selectedEyeChanged = StoppableNotifier();

  SelectedEyeViewModel(this._selectedEyeModel)
  {
    _selectedEyeModel.selectedEye.addListener(selectedEyeChanged.notifyListeners);
  }

  @override
  void dispose()
  {
    _selectedEyeModel.selectedEye.removeListener(selectedEyeChanged.notifyListeners);
  }

  SelectedEye get selectedEye => _selectedEyeModel.selectedEye.value;

  void changeEye(SelectedEye eye) {
    _selectedEyeModel.selectedEye.value = eye;
  }

  int get selectedEyeIndex => _selectedEyeModel.selectedEye.value == SelectedEye.LEFT ? 0 : 1;

  void changeEyeByIndex(int index) {
    _selectedEyeModel.selectedEye.value = index == 0 ? SelectedEye.LEFT : SelectedEye.RIGHT;
  }
}

class SelectedEyeViewModelFactory extends ViewModelFactory<SelectedEyeViewModel> {
  final SelectedEyeModel _selectedEyeModel;

  SelectedEyeViewModelFactory(this._selectedEyeModel);

  @override
  SelectedEyeViewModel createViewModel() {
    return SelectedEyeViewModel(_selectedEyeModel);
  }
}
