import 'package:flutter/material.dart';

InputDecoration defaultInputDecoration(String hintText) {
  const borderColor = Color(0x38FFFFFF);
  const borderWidth = 1.5;

  return InputDecoration(
    hintText: hintText,
    hintStyle: TextStyle(color: Colors.grey[500]),
    filled: true,
    fillColor: const Color.fromARGB(43, 217, 217, 217),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(width: borderWidth, color: borderColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(width: borderWidth, color: borderColor),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(width: borderWidth, color: borderColor),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(width: 1.5, color: Color(0x38FFFFFF)),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
  );
}
