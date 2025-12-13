import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:govcomplaint/core/them/color_app.dart';

class HomeAppbarDicoration extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget child;
  final double height;

  const HomeAppbarDicoration({
    super.key,
    required this.child,
    this.height = 180,
  });

  @override
  Size get preferredSize => Size.fromHeight(height.h);

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _SoftWaveClipper(),
      child: Container(
        height: height.h,
        width: double.infinity,
        decoration: const BoxDecoration(color: AppColors.secondaryDarkTeal),
        child: Column(
          children: [
            Expanded(child: child),

            Container(height: 4.h, color: AppColors.primaryGold),
          ],
        ),
      ),
    );
  }
}

class _SoftWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, size.height - 20);

    path.quadraticBezierTo(
      size.width * 0.5,
      size.height,
      size.width,
      size.height - 20,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
