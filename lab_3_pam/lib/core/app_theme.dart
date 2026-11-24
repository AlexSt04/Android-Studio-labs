import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF0E8CAE);
  static const cardTop = Color(0xFF2FADC0);
  static const cardBottom = Color(0xFF1C9CB6);
  static const dark = Color(0xFF1F2A44);
  static const grey = Color(0xFF8E94A3);
  static const lightGrey = Color(0xFFF3F3F5);
  static const green = Color(0xFF7CC4B0);
  static const greenBg = Color(0xFFD5EDE6);
}

class AppText {
  static TextStyle jakarta(double size, FontWeight w, Color c) =>
      GoogleFonts.plusJakartaSans(fontSize: size, fontWeight: w, color: c);

  static TextStyle openSans(double size, FontWeight w, Color c) =>
      GoogleFonts.openSans(fontSize: size, fontWeight: w, color: c);
}
