import 'package:flutter/material.dart';

class FilterChip extends StatelessWidget {
  const FilterChip({super.key, required this.onTap, required this.text, this.bgColor, this.textColor, required this.isDisabled});
  final VoidCallback onTap;
  final String text;
  final Color? bgColor;
  final Color? textColor;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(),
      ),
    );
  }
}
