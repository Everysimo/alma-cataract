import 'package:flutter/material.dart';

class StoppableNotifier extends ChangeNotifier {
  bool isActive = true;

  void stop() {
    isActive = false;
  }

  void start() {
    isActive = true;
  }

  @override
  void notifyListeners() {
    if (isActive) {
      super.notifyListeners();
    }
  }
}
