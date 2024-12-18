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
}

class SelectedEyeViewModelFactory extends ViewModelFactory<SelectedEyeViewModel> {
  final SelectedEyeModel _selectedEyeModel;

  SelectedEyeViewModelFactory(this._selectedEyeModel);

  @override
  SelectedEyeViewModel createViewModel() {
    return SelectedEyeViewModel(_selectedEyeModel);
  }
}
