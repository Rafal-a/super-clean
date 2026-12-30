import 'package:flutter/material.dart';

enum GenderOptions {
  female('Female', Icons.woman_outlined),
  male('Male', Icons.man),
  preferNotToSay('Prefer not to say', Icons.question_mark_outlined);


  final String label;
  final IconData icon;

  const GenderOptions(this.label, this.icon);
}