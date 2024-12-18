import 'package:flutter/cupertino.dart';

class SelectedEyeModel {
  late ValueNotifier<SelectedEye> selectedEye;

  SelectedEyeModel(SelectedEye eye){
    selectedEye = ValueNotifier(eye);
  }
}


enum SelectedEye{
  LEFT,
  RIGHT
}