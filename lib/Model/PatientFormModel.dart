import 'package:flutter/cupertino.dart';

class PatientFormModel {
  late final ValueNotifier<String?> patientName;
  late final ValueNotifier<String?> dateOfBirth;

  PatientFormModel(String patientName,String dateOfBirth)
  {
    this.patientName = ValueNotifier(patientName);
    this.dateOfBirth = ValueNotifier(dateOfBirth);
  }
  
}