import 'package:flutter/material.dart';
import 'package:smartbuy/core/utils/theme.dart';

class TextView extends StatelessWidget {
  final String texto; // = "",
  final Color color; //= Colors.black,
  final FontWeight fontWeight; //= FontWeight.bold,
  final double? fontSize;
  final TextAlign? textAlign; //= TextAlign.justifS
  final TextStyle? textStyle;
  final int? maxLines;

  const TextView({
    super.key,
    this.texto = "",
    this.color = Colors.black,
    this.fontWeight = FontWeight.bold,
    this.fontSize,
    this.textAlign,
    this.textStyle,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme();
    return Text(texto,
        maxLines: maxLines,
        textAlign: textAlign,
        style: textStyle ??
            appTheme.getTheme().textTheme.titleLarge?.copyWith(
                color: color, fontWeight: fontWeight, fontSize: fontSize));
  }
}
