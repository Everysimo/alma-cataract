import 'package:flutter/cupertino.dart';

class MultiValueListenableBuilder extends StatelessWidget {
  final List<ValueNotifier> notifiers;
  final Widget Function() child;

  const MultiValueListenableBuilder(
      {super.key, required this.notifiers, required this.child});

  @override
  Widget build(BuildContext context) {
    return makeWidget(notifiers);
  }

  Widget makeWidget(List<ValueNotifier> notifiers)
  {
    if(notifiers.isEmpty) return child();
    ValueNotifier valueNotifier = notifiers[0];
    return ValueListenableBuilder(valueListenable: valueNotifier, builder: (_,__,___) {
      return makeWidget(notifiers.sublist(1));
    });
  }
}
