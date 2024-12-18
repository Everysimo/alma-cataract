import 'package:alma_calculator/Data/CalculationData.dart';
import 'package:flutter/cupertino.dart';

class EyeFormModel{

  final ValueNotifier<double?> al = ValueNotifier(null);
  final ValueNotifier<double?> k1 = ValueNotifier(null);
  final ValueNotifier<double?> k2 = ValueNotifier(null);
  final ValueNotifier<double?> targetRx = ValueNotifier(null);
  final ValueNotifier<double?> iolModelValue = ValueNotifier(null);
  final ValueNotifier<String?> manufacturer = ValueNotifier(null);
  final ValueNotifier<String?> iolModel = ValueNotifier(null);
  final ValueNotifier<CalculationData?> calculationData = ValueNotifier(null);







}