import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../styles/app_color.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../styles/app_color.dart';

class VerticalDottedDivider extends StatelessWidget {
  final double dotWidth;
  final double spacing;
  final int dotCount;
  final double? portraitDotHeight;
  final double? landscapeDotHeight;

  const VerticalDottedDivider({
    Key? key,
    this.dotWidth = 3.0,
    this.spacing = 5.0,
    this.dotCount = 5,
    this.portraitDotHeight,
    this.landscapeDotHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    // Adjust height depending on orientation
    double adjustedDotHeight = (isPortrait ? (portraitDotHeight ?? 8.0) : (landscapeDotHeight ?? 12.0)).h;
    double adjustedDotWidth = dotWidth.w;
    double adjustedSpacing = spacing.h;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(dotCount, (index) {
        return Padding(
          padding: EdgeInsets.only(bottom: adjustedSpacing),
          child: Container(
            width: adjustedDotWidth,
            height: adjustedDotHeight,
            decoration: BoxDecoration(
              color: MyAppColors.gray,
              borderRadius: BorderRadius.circular(adjustedDotWidth / 2),
            ),
          ),
        );
      }),
    );
  }
}


