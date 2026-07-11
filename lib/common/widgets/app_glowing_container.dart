import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:spender/features/theme/presentation/providers/theme_provider.dart';

/// A reusable container that supports glowing corners and bottom glow.
class AppGlowingContainer extends StatelessWidget {
  final Widget child;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final Color? glowColor;
  final double? borderRadius;
  final bool glowTopLeft;
  final bool glowTopRight;
  final bool glowBottomLeft;
  final bool glowBottomRight;
  final bool glowBottom;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? borderColor;

  const AppGlowingContainer({
    required this.child,
    super.key,
    this.height,
    this.width,
    this.backgroundColor = Colors.white,
    this.glowColor = Colors.blue,
    this.borderRadius = 10,
    this.glowTopLeft = false,
    this.glowTopRight = false,
    this.glowBottomLeft = false,
    this.glowBottomRight = false,
    this.glowBottom = false, // Added bottom glow flag
    this.padding,
    this.margin,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context).colors;
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: Stack(
        children: [
          // Base layer with optional corner glows
          Container(
            width: width ?? 1.sw,
            height: height?.h,
            decoration: BoxDecoration(
              color: backgroundColor?.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(borderRadius?.r ?? 10.r),
              border: Border.all(
                color: borderColor ?? theme.alternate,
              ),
            ),
            child: Stack(
              children: [
                // Corner Glow Effects
                if (glowTopLeft)
                  _buildGlow(Alignment.topLeft, glowColor ?? theme.primary),
                if (glowTopRight)
                  _buildGlow(Alignment.topRight, glowColor ?? theme.primary),
                if (glowBottomLeft)
                  _buildGlow(Alignment.bottomLeft, glowColor ?? theme.primary),
                if (glowBottomRight)
                  _buildGlow(Alignment.bottomRight, glowColor ?? theme.primary),

                // Bottom Glow Effect (Box shadow, not gradient)
                if (glowBottom) _buildBottomGlow(glowColor ?? theme.primary),

                // The child content of the container
                Container(
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(borderRadius?.r ?? 10.r),
                  ),
                  padding: padding ?? EdgeInsets.zero,
                  child: child,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Corner Glow Helper Method
  Widget _buildGlow(Alignment alignment, Color color) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: [
            BoxShadow(
              color: color,
              blurRadius: 1.r,
              spreadRadius: 0.5.r,
            ),
          ],
        ),
      ),
    );
  }

  // Bottom Glow Helper Method (box shadow effect)
  Widget _buildBottomGlow(Color color) {
    return Positioned(
      bottom: 0,
      left: 1,
      right: 0,
      child: Container(
        height: 15,
        // Adjust the height of the bottom glow
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide.none, // No border on top
            left: BorderSide.none, // No border on left
            right: BorderSide.none, // No border on right

          ),
          borderRadius: BorderRadius.circular(15.r),

          boxShadow: [
            BoxShadow(
              color: color,
              blurRadius: 1.5.r, // Shadow blur effect
              spreadRadius: 1.5.r, // Spread the shadow slightly
            ),
          ],
        ),
      ),
    );
  }
}
