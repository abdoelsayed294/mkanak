import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';

// class CustomOutlineButton extends StatelessWidget {
//   final VoidCallback onPressed;
//   final IconData icon;
//   final Color backGroundColor;
//   const new({
//     super.key,
//     required this.onPressed,
//     required this.icon,
//     required this.backGroundColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return OutlinedButton(
//       onPressed: onPressed,
//       style: OutlinedButton.styleFrom(
//         padding: EdgeInsetsDirectional.all(13.5.r),
//         backgroundColor: backGroundColor,
//         side: BorderSide.none,
//         shape: CircleBorder(),
//       ),
//       child: Icon(icon),
//     );
//   }
// }

class CircleActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color backColor;

  const CircleActionButton({
    required this.icon,
    required this.onTap,
    required this.backColor
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38.w,
        height: 38.w,
        decoration: BoxDecoration(
          color: backColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.12),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 18.sp, color: AppColors.black),
      ),
    );
  }
}
