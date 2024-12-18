import 'package:alma_calculator/Model/ManufacturersIOLModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelFactory.dart';
import 'package:alma_calculator/Utility/LoadingValueNotifier.dart';
import 'package:alma_calculator/Utility/StoppableNotifier.dart';


class ManufacturersViewModel extends ViewModel{

  final ManufacturersIOLModel manufacturersIOLModel;

  final StoppableNotifier loadingStateChanged = StoppableNotifier();

  ManufacturersViewModel({required this.manufacturersIOLModel}){
    manufacturersIOLModel.manufacturersMap.loadingState.addListener(loadingStateChanged.notifyListeners);
  }

  @override
  void dispose() {
    manufacturersIOLModel.manufacturersMap.loadingState.removeListener(loadingStateChanged.notifyListeners);

  }

  LoadingState get loadingState => manufacturersIOLModel.manufacturersMap.loadingState.value;

  List<String> get manufacturers {
    if(manufacturersIOLModel.manufacturersMap.loadingState.value != LoadingState.LOADED) return List.empty();
    return List.from(manufacturersIOLModel.manufacturersMap.value!.keys);
  }

  List<String> modelsOfManufacturer(String manufacturer) {
    if(manufacturersIOLModel.manufacturersMap.loadingState.value != LoadingState.LOADED) return List.empty();
    if(manufacturersIOLModel.manufacturersMap.value![manufacturer] == null) return List.empty();
    return List.from(manufacturersIOLModel.manufacturersMap.value![manufacturer]!.keys);
  }

}

class ManufacturersViewModelFactory extends ViewModelFactory<ManufacturersViewModel>{
  final ManufacturersIOLModel manufacturersIOLModel;

  ManufacturersViewModelFactory(this.manufacturersIOLModel);

  @override
  ManufacturersViewModel createViewModel()
  {
    return ManufacturersViewModel(manufacturersIOLModel: manufacturersIOLModel);
  }



}