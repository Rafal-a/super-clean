import 'package:flutter/material.dart';

enum NavTabs {
  home('Home', Icons.home_rounded, '/home'),
  pricePlan('Price Plan', Icons.credit_card, '/price-plan'),
  history('History', Icons.history, '/history'),
  profile('Profile', Icons.person, '/profile');

  final String label;
  final IconData icon;
  final String path;

  const NavTabs(this.label, this.icon, this.path);
}
