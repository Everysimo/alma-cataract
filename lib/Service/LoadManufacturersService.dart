import 'dart:convert';

import 'package:flutter/services.dart';

class LoadManufacturersService {
  final AssetBundle assetBundle;
  final String assetPath;

  LoadManufacturersService(this.assetBundle, this.assetPath);

  Future<Map<String, Map<String, double>>?> getManufacturers() async {
    final String response = await assetBundle.loadString(assetPath);
    final Map<String, dynamic> data = json.decode(response);

    Map<String, List<String>> manufacturersTemp = {};
    Map<String, Map<String, double>> modelValuesTemp = {};

    data.forEach((manufacturer, models) {
      if (models is Map<String, dynamic>) {
        manufacturersTemp[manufacturer] = models.keys.toList();
        modelValuesTemp[manufacturer] = models.map((model, value) {
          return MapEntry(model, value.toDouble());
        });
      }
    });
    return modelValuesTemp;
  }
}
