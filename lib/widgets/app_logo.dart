import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  final double width;
  final double height;
  final EdgeInsetsGeometry padding;
  final bool boxed;

  const AppLogo({
    super.key,
    this.width = 170,
    this.height = 90,
    this.padding = const EdgeInsets.all(12),
    this.boxed = true,
  });

  @override
  Widget build(BuildContext context) {
    final image = Padding(
      padding: padding,
      child: const Image(
        image: AssetImage('assets/images/joyno_logo.png'),
        fit: BoxFit.contain,
      ),
    );

    if (!boxed) {
      return SizedBox(width: width, height: height, child: image);
    }

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.surface,
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: image,
    );
  }
}
