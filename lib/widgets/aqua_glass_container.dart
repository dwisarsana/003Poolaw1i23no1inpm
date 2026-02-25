import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:pool_ai/core/constants/app_colors.dart';

class AquaGlassContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool hasReflection;

  const AquaGlassContainer({
    Key? key,
    required this.child,
    this.width,
    this.height,
    this.borderRadius,
    this.padding,
    this.hasReflection = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final effectiveBorderRadius = borderRadius ?? BorderRadius.circular(24);

    return ClipRRect(
      borderRadius: effectiveBorderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: width,
          height: height,
          padding: padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: effectiveBorderRadius,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.crystalAquaBlue.withOpacity(0.12),
                Colors.white.withOpacity(0.08),
              ],
            ),
            boxShadow: [
              // Glow Halo
              BoxShadow(
                color: AppColors.crystalAquaBlue.withOpacity(0.15),
                blurRadius: 30,
                spreadRadius: -5,
                offset: const Offset(0, 15),
              ),
              // Depth Shadow
              BoxShadow(
                color: AppColors.deepOceanBlue.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Caustic Border (Simulated with Inner Container)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: effectiveBorderRadius,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.25),
                      width: 1.5,
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      stops: const [0.0, 0.4, 1.0],
                      colors: [
                        Colors.white.withOpacity(0.4),
                        Colors.white.withOpacity(0.1),
                        Colors.white.withOpacity(0.05),
                      ],
                    ),
                  ),
                ),
              ),

              if (hasReflection)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: (height != null) ? height! * 0.4 : 60,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withOpacity(0.2),
                          Colors.white.withOpacity(0.0),
                        ],
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: effectiveBorderRadius.topLeft,
                        topRight: effectiveBorderRadius.topRight,
                      ),
                    ),
                  ),
                ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
