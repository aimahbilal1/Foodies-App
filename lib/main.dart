import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodies_app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const FoodiesApp());
}
