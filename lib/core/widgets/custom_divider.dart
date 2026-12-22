import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CustomHorizintalline extends StatelessWidget {
  const CustomHorizintalline({
    super.key,
    this.color = Colors.white,
    this.height = 1,
  });
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: height.h,
        // width: 250.w,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }
}

class CustomVerticalline extends StatelessWidget {
  const CustomVerticalline({
    super.key,
    this.color = Colors.white,
    this.height = 10,
    this.width = 1.2,
  });
  final Color color;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: height.h,
        width: width.w,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }
}
