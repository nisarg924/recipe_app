import 'package:flutter/material.dart';

class QuoteThemeModel {
  final Gradient backgroundGradient;
  final String greetingText;
  final String quoteDescription;
  final List<Color>? appBarGradient;

  const QuoteThemeModel({
    required this.backgroundGradient,
    required this.greetingText,
    required this.quoteDescription,
    this.appBarGradient,
  });
}
