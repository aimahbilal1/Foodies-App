import 'package:flutter/material.dart';

class SizeConfig {
  static late double width;
  static late double height;

  void init(BuildContext context) {
    final mq = MediaQuery.of(context);
    width = mq.size.width;
    height = mq.size.height;
  }
}

double w(double input) => (input / 375) * SizeConfig.width;
double h(double input) => (input / 812) * SizeConfig.height;
