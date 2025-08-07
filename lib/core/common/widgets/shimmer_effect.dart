import 'package:flutter/material.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerEffect extends StatelessWidget {
  const ShimmerEffect({
    super.key,
     this.width,
     this.height,
    this.radius = 0,
    this.color,
  });

  final double? width, height, radius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? AppColors.whiteLightColour,
          borderRadius: BorderRadius.circular(radius != null ? radius! : 0),
        ),
      ),
    );
  }
}


