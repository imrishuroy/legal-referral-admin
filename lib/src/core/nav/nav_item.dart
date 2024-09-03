import 'package:flutter/material.dart';

class NavItem {
  NavItem({
    required this.route,
    required this.label,
    required this.iconPath,
    this.child,
  });
  final String route;
  final String label;
  final String iconPath;
  final Widget? child;
}
