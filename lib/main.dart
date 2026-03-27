import 'package:flutter/material.dart';
import 'api_servis.dart';
import 'app.dart';
import 'controllers/counter_controller.dart';
import 'models/counter_model.dart';

void main() {
  final counterModel = CounterModel();
  final counterController = CounterController(counterModel);
ApiServis().veriGonder("Deneme Bilgisayarı");
  
  
  runApp(MyApp(controller: counterController));
}
