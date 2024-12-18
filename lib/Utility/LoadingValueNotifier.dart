import 'package:flutter/cupertino.dart';

class LoadingValueNotifier<T>{
  final ValueNotifier<LoadingState> loadingState;
  T? value;
  LoadingValueNotifier() : loadingState = ValueNotifier(LoadingState.NOT_LOADED);
  void addListener(void Function() callback)
  {
    loadingState.addListener(callback);
  }

  void removeListener(void Function() callback)
  {
    loadingState.removeListener(callback);
  }

}

enum LoadingState{
  NOT_LOADED,
  LOADING,
  ERROR,
  LOADED
}