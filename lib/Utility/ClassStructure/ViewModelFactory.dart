import 'ViewModel.dart';

abstract class ViewModelFactory<T extends ViewModel>{
  T createViewModel();
}