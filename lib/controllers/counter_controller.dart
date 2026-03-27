import 'package:flutter/foundation.dart';

import '../models/counter_model.dart';

class CounterController extends ChangeNotifier {
  CounterController(this._counterModel);

  final CounterModel _counterModel;

  int get count => _counterModel.count;

  void incrementCounter() {
    _counterModel.increment();
    notifyListeners();
  }
}
