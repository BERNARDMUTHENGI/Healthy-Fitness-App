import 'package:flutter/material.dart';
import 'package:health_fit/constants.dart';

final mainButtonStyle = ElevatedButton.styleFrom(
  backgroundColor: purpleColor,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
  padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 16),
  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
);

// Slightly bigger style for the alternate login buttons
final altButtonStyle = ElevatedButton.styleFrom(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
);