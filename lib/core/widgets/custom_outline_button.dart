import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomOutlineButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final Color backGroundColor;
  const new({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.backGroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsetsDirectional.all(13.5.r),
        backgroundColor: backGroundColor,
        side: BorderSide.none,
        shape: CircleBorder(),
      ),
      child: Icon(icon),
    );
  }
}
