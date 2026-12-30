import 'package:flutter/material.dart';

enum GenderOptions {
  female('Female', Icons.woman_outlined),
  male('Male', Icons.man);


  final String label;
  final IconData icon;

  const GenderOptions(this.label, this.icon);
}