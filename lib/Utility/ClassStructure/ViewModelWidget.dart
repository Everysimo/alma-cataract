import 'package:alma_calculator/Utility/ClassStructure/ViewModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelFactory.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

abstract class ViewModelWidget<T extends ViewModel> extends StatelessWidget {
  const ViewModelWidget({super.key, this.factory});
  final ViewModelFactory<T>? factory;

  @override
  Widget build(BuildContext context) {

    ViewModelFactory<T> viewModelFactory = factory != null ? factory! :context.read();
    return Provider<T>(
      create: (_) {
        return viewModelFactory.createViewModel();
      },
      dispose: (_,T value) {
        value.dispose();
      },
      builder: (context, _) {
        T value = context.read();
        return widgetToBuild(context, value);
      },
    );
  }

  Widget widgetToBuild(BuildContext context, T viewModel);
}

abstract class ViewModelWidget2<T extends ViewModel, V extends ViewModel>
    extends StatelessWidget {
  const ViewModelWidget2({super.key, this.factory, this.factory2});
  final ViewModelFactory<T>? factory;
  final ViewModelFactory<V>? factory2;

  @override
  Widget build(BuildContext context) {
    ViewModelFactory<T> viewModelFactory = factory != null ? factory! : context.read();
    ViewModelFactory<V> viewModelFactory2 = factory2 != null ? factory2! : context.read();
    return MultiProvider(
      providers: [
        Provider(
          create: (_) {
            return viewModelFactory.createViewModel();
          },
          dispose: (_,T value){
            value.dispose();
          },
        ),
        Provider(
          create: (_) {
            return viewModelFactory2.createViewModel();
          },
          dispose: (_,V value){
            value.dispose();
          },
        ),
      ],
      builder: (context, _) {
        T value = context.read();
        V value2 = context.read();
        return widgetToBuild(context, value,value2);
      },
    );
  }

  Widget widgetToBuild(BuildContext context, T viewModel,V viewModel2);
}
