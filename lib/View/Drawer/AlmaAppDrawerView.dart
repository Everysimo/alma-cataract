import 'package:alma_calculator/Model/SelectedEyeModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelWidget.dart';
import 'package:alma_calculator/ViewModel/SelectedEyeViewModel.dart';
import 'package:flutter/material.dart';

import 'EyeTile.dart';

class AlmaAppDrawerView extends ViewModelWidget<SelectedEyeViewModel> {
  const AlmaAppDrawerView({super.key});

  @override
  Widget widgetToBuild(
      BuildContext context, SelectedEyeViewModel drawerViewModel) {
    return Drawer(
      child: Container(
        color: Colors.green, // Sfondo verde del Drawer
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.green,
              ),
              child: Text(
                'Select Eye',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListenableBuilder(
              builder: (context, _) {
                return Column(
                  children: [
                    EyeTile(
                      isSelected:
                          drawerViewModel.selectedEye == SelectedEye.LEFT,
                      onTap: () {
                        drawerViewModel.changeEye(SelectedEye.LEFT);
                      },
                      eyeDirection: 'Left',
                    ),
                    EyeTile(
                      isSelected:
                          drawerViewModel.selectedEye == SelectedEye.RIGHT,
                      onTap: () {
                        drawerViewModel.changeEye(SelectedEye.RIGHT);
                      },
                      eyeDirection: 'Right',
                    ),
                  ],
                );
              },
              listenable: drawerViewModel.selectedEyeChanged,
            ),
          ],
        ),
      ),
    );
  }
}
