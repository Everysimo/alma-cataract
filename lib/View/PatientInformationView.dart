import 'package:alma_calculator/Utility/BasicWidgets/CommonBasicWidget.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelWidget.dart';
import 'package:alma_calculator/View/References/ReferencesWidget.dart';
import 'package:alma_calculator/constants/common_functions.dart';
import 'package:alma_calculator/utils/colors.dart';
import 'package:flutter/material.dart';

import '../ViewModel/PatientDataViewModel.dart';

class PatientInformationView extends ViewModelWidget<PatientDataViewModel> {
  const PatientInformationView({super.key});

  @override
  Widget widgetToBuild(
      BuildContext context, PatientDataViewModel patientDataViewModel) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final textTheme = Theme.of(context).textTheme;

    // Fattore di scala per font
    double fontScale =
        (width / 1440).clamp(0.7, 1.0); // Min 80%, Max 100% (desktop)

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: width,
          height: height * 0.08,
          child: Text(
            'IOL Power Calculator',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF69C44D),
              fontSize: 40 * fontScale, // Font adattivo
              fontFamily: 'TT Hoves',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          width: (width * 0.95).clamp(800, 1440),
          // Limiti alla larghezza
          height: height * 0.25,
          clipBehavior: Clip.antiAlias,
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 2, color: Color(0xFF69C44D)),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.001, vertical: height * 0.02),
                child: Container(
                  width: (width * 0.2).clamp(120, 180),
                  height: height * 0.10,
                  child: Icon(
                    Icons.menu_book_sharp,
                    size: height * 0.1,
                    color: Colors.green,
                  ),
                ),
              ),
              // Testo
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.001, vertical: height * 0.02),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Advanced Lens Measurement Approach (ALMA)',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20 * fontScale,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      Text(
                        'IOL power calculation formula for eyes undergoing previous myopic refractive surgery (PRK or LASIK)',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14 * fontScale,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return const ReferencesWidget();
                            },
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(180, 30),
                          maximumSize: Size(200, 30),
                          backgroundColor: green,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "Show References",
                              style: TextStyle(
                                  fontSize: 14 * fontScale,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white),
                            ),
                            Icon(Icons.arrow_circle_right_outlined,color: white,size: 15,)
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        CommonFunctions.blankSpace(height * 0.02, 0),
        Container(
          width: (width * 0.10).clamp(550, 1440),
          height: 250,
          decoration: ShapeDecoration(
            color: Color(0x4C6AC54E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: (width * 0.8).clamp(200, 500),
                height: 300,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Icon(Icons.person,size: 25,),
                        CommonFunctions.blankSpace(0, 10),
                        SizedBox(
                          height: 30,
                          child: Text(
                            'Patient card',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 26,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: width,
                                  child: Text(
                                    'Name',
                                    style: TextStyle(
                                      color: Color(0xFF69C44D),
                                      fontSize: 16,
                                      fontFamily: 'TT Hoves',
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.16,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                CustomWhiteTextField(
                                    textTheme,
                                    TextEditingController(
                                        text: patientDataViewModel.patientName),
                                    "Enter patient name",
                                    false,
                                    Icons.supervised_user_circle,
                                    patientDataViewModel.changePatientName)
                              ],
                            ),
                          ),
                          const SizedBox(height: 2),
                          Container(
                            width: width,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  child: Text(
                                    'Date of Birth',
                                    style: TextStyle(
                                      color: Color(0xFF69C44D),
                                      fontSize: 16,
                                      fontFamily: 'TT Hoves',
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.16,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                ListenableBuilder(
                                  listenable:
                                      patientDataViewModel.dateOfBirthNotifier,
                                  builder:
                                      (BuildContext context, Widget? child) {
                                    return TextField(
                                      controller: TextEditingController(
                                          text:
                                              patientDataViewModel.dateOfBirth),
                                      //_dobController,
                                      decoration: InputDecoration(
                                          prefixIcon: Icon(
                                            Icons.calendar_today,
                                            color: green,
                                          ),
                                          hintText: 'Select date of birth',
                                          hintStyle: textTheme.bodySmall!
                                              .copyWith(color: Colors.black),
                                          fillColor: white,
                                          filled: true,
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            borderSide:
                                                BorderSide(color: Colors.white),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            borderSide:
                                                BorderSide(color: Colors.green),
                                          ),
                                          disabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            borderSide:
                                                BorderSide(color: Colors.grey),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            borderSide:
                                                BorderSide(color: Colors.green),
                                          )),
                                      readOnly: true,
                                      onTap: () {
                                        patientDataViewModel
                                            .changePatientDateOfBirth(context);
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
