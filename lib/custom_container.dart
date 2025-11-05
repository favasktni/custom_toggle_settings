import 'dart:ui';
import 'package:flutter/material.dart';

class CustomGlassContainer extends StatelessWidget {
  final Widget? child;
  final double borderRadius;
  final Color? borderColor;
  final double borderWidth;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final double? height;
  final double? width;
  final Color? backgroundColor; // optional tint
  final double blurX;
  final double blurY;
  final bool addShadow;

  const CustomGlassContainer({
    super.key,
    this.child,
    this.borderRadius = 0,
    this.borderColor,
    this.borderWidth = 2,
    this.padding = const EdgeInsets.all(12),
    this.margin = const EdgeInsets.all(8),
    this.height,
    this.width,
    this.backgroundColor,
    this.blurX = 5,
    this.blurY = 15,
    this.addShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurX, sigmaY: blurY),
        child: Container(
          height: height,
          width: width,
          margin: margin,
          padding: padding,
          decoration: BoxDecoration(
            color: (backgroundColor ?? Colors.cyan).withOpacity(0.1),
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: Colors.cyan.withOpacity(0.2),
              // color: borderColor ?? themeColor.withOpaci,
              width: borderWidth,
            ),
            boxShadow: addShadow
                ? [
                    // BoxShadow(
                    //   color: Colors.white.withOpacity(0.1),
                    //   blurRadius: 20,
                    //   offset: const Offset(5, 8),
                    // ),
                  ]
                : [],
          ),
          child: child,
        ),
      ),
    );
  }
}
