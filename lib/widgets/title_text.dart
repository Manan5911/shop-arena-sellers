import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TitleTextWidget extends StatelessWidget {
  const TitleTextWidget(
      {Key? key,
        required this.label,
        this.fontSize = 20,
        this.color,
        this.maxLines,})
      : super(key: key);

  final String label;
  final double fontSize;
  final Color? color;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      maxLines: maxLines,
      style: GoogleFonts.poppins(
          fontSize: fontSize,
          color: color,
          fontWeight: FontWeight.bold,),
    );
  }
}
