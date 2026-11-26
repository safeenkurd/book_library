import 'package:flutter/material.dart';

Color hexToColor(String hex) {
  var cleaned = hex.replaceAll('#', '');
  if (cleaned.length == 6) cleaned = 'FF$cleaned';
  return Color(int.parse(cleaned, radix: 16));
}

String formatRating(num rating) => rating.toStringAsFixed(1);

String yearLabel(Map book) {
  final year = book['year'];
  final era = book['era']?.toString() ?? 'CE';
  if (era == 'BCE') return '$year BCE';
  return '$year';
}
