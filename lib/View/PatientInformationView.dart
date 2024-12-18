import 'package:alma_calculator/Utility/ClassStructure/ViewModelWidget.dart';
import 'package:flutter/material.dart';

import '../ViewModel/PatientDataViewModel.dart';

class PatientInformationView extends ViewModelWidget<PatientDataViewModel> {
  const PatientInformationView({super.key});

  @override
  Widget widgetToBuild(
      BuildContext context, PatientDataViewModel patientDataViewModel) {
    return Column(
      children: [
        const Text(
          'Advanced Lens Measurement Approach (ALMA)',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        const Text(
          'IOL power calculation formula for eyes undergoing previous myopic refractive surgery (PRK or LASIK)',
          style: TextStyle(
            fontSize: 18,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        const Text(
          'Patient name',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          constraints: const BoxConstraints(maxWidth: 400),
          child: TextField(
            controller: TextEditingController(
                text: patientDataViewModel.patientName), //_nameController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Enter patient name',
            ),
            onChanged: patientDataViewModel.changePatientName,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Date of Birth',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          constraints: const BoxConstraints(maxWidth: 400),
          child: ListenableBuilder(
            listenable: patientDataViewModel.dateOfBirthNotifier,
            builder: (BuildContext context, Widget? child) {
              return TextField(
                controller: TextEditingController(
                    text: patientDataViewModel.dateOfBirth), //_dobController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Select date of birth',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true,
                onTap: () {
                  patientDataViewModel.changePatientDateOfBirth(context);
                },
              );
            },
          ),
        )
      ],
    );
  }
}
