import 'package:alma_calculator/Utility/LoadingValueNotifier.dart';

import '../Service/LoadManufacturersService.dart';

class ManufacturersIOLModel {
  LoadingValueNotifier<Map<String, Map<String, double>>> manufacturersMap =
      LoadingValueNotifier();

  final LoadManufacturersService loadManufacturersService;

  ManufacturersIOLModel(this.loadManufacturersService);

  Future<void> loadManufacturers() async {
    manufacturersMap.loadingState.value = LoadingState.LOADING;
    Map<String, Map<String, double>>? manufacturers =
        await loadManufacturersService.getManufacturers();
    manufacturersMap.value = manufacturers;
    if (manufacturers == null) {
      manufacturersMap.loadingState.value = LoadingState.ERROR;
    }
    else{
      manufacturersMap.loadingState.value = LoadingState.LOADED;
    }

  }
}
