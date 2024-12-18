
import 'CalculationData.dart';

class Patient{
  final String name;
  String? dateOfBirth;
  CalculationData? leftEye;
  CalculationData? rightEye;

  Patient({required this.name, this.dateOfBirth});
}