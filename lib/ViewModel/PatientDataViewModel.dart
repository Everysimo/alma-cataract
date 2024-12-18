import 'package:alma_calculator/Model/PatientFormModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelFactory.dart';
import 'package:alma_calculator/Utility/StoppableNotifier.dart';
import 'package:flutter/material.dart';


class PatientDataViewModel extends ViewModel{
  final PatientFormModel formModel;

  final StoppableNotifier dateOfBirthNotifier = StoppableNotifier();

  PatientDataViewModel({required this.formModel})
  {
    formModel.dateOfBirth.addListener(dateOfBirthNotifier.notifyListeners);
  }

  @override
  void dispose() {
    formModel.dateOfBirth.removeListener(dateOfBirthNotifier.notifyListeners);
  }

  void changePatientName(String text)
  {
    formModel.patientName.value = text;
  }

  String? get patientName => formModel.patientName.value;

  Future<void> changePatientDateOfBirth(BuildContext context)
  async {
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (selectedDate != null) {
      formModel.dateOfBirth.value = '${selectedDate.toLocal()}'.split(' ')[0];
    }
  }

  String? get dateOfBirth => formModel.dateOfBirth.value;

}

class PatientDataViewModelFactory extends ViewModelFactory<PatientDataViewModel>{
  final PatientFormModel patientFormModel;

  PatientDataViewModelFactory(this.patientFormModel);

  @override
  PatientDataViewModel createViewModel()
  {
    return PatientDataViewModel(formModel: patientFormModel);
  }


}