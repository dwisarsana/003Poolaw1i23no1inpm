import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:pool_ai/core/constants/app_colors.dart';
import 'package:pool_ai/widgets/aqua_glass_container.dart';

class WaterShimmerCard extends StatelessWidget {
  final double width;
  final double height;
  final Widget? child;
  final bool isLoading;

  const WaterShimmerCard({
    Key? key,
    this.width = double.infinity,
    this.height = 200,
    this.child,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Shimmer.fromColors(
        baseColor: AppColors.crystalAquaBlue.withOpacity(0.1),
        highlightColor: AppColors.sunlightGold.withOpacity(0.2),
        period: const Duration(milliseconds: 2000),
        child: AquaGlassContainer(
          width: width,
          height: height,
          child: Container(
            color: Colors.white.withOpacity(0.1),
          ),
        ),
      );
    }

    return AquaGlassContainer(
      width: width,
      height: height,
      child: child ?? const SizedBox(),
    );
  }
}
