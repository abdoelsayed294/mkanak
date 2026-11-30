import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/networking/Failure.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';

enum DialogType { success, error, warning, info }

class _DialogTypeStyle {
  final Color color;
  final Color softColor;
  final IconData icon;
  const _DialogTypeStyle(this.color, this.softColor, this.icon);
}

const Map<DialogType, _DialogTypeStyle> _dialogStyles = {
  DialogType.success: _DialogTypeStyle(
    AppColors.primary,
    AppColors.mlGreen,
    Icons.check_circle_rounded,
  ),
  DialogType.error: _DialogTypeStyle(
    AppColors.rRed,
    AppColors.lightRed,
    Icons.error_rounded,
  ),
  DialogType.warning: _DialogTypeStyle(
    AppColors.secoundry,
    AppColors.lYellow,
    Icons.warning_rounded,
  ),
  DialogType.info: _DialogTypeStyle(
    AppColors.blue,
    AppColors.bBlue,
    Icons.info_rounded,
  ),
};

class DialogUtils {
  static bool _isLoadingVisible = false;

  static bool _isMessageVisible = false;

  static void showLoading({
    required BuildContext context,
    String message = 'Loading...',
  }) {
    if (_isLoadingVisible) return;
    _isLoadingVisible = true;
    showDialog(
      barrierDismissible: false,
      useRootNavigator: true,
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.12),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 28.h,
                  width: 28.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Flexible(
                  child: Text(
                    message,
                    style: TextStyles.font14DarkGreenSemiBold(context),
                    textAlign: TextAlign.left,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).then((_) => _isLoadingVisible = false);
  }

  static void hideLoading(BuildContext context) {
    if (!_isLoadingVisible) return;
    _isLoadingVisible = false;
    Navigator.of(context, rootNavigator: true).pop();
  }

  static void showFailure({
    required BuildContext context,
    required Failure failure,
    String? title,
    String? posActionName,
    Function? posAction,
  }) {
    showMessage(
      context: context,
      message: failure.fullMessage,
      title: title,
      type: DialogType.error,
      posActionName: posActionName,
      posAction: posAction,
    );
  }

  static void showMessage({
    required BuildContext context,
    required String message,
    String? title,
    DialogType type = DialogType.error,
    String? posActionName,
    Function? posAction,
    String? negActionName,
    Function? negAction,
  }) {
    if (_isMessageVisible) return;
    _isMessageVisible = true;

    final style = _dialogStyles[type]!;

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 20.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(24.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.12),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 64.h,
                  width: 64.w,
                  decoration: BoxDecoration(
                    color: style.softColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(style.icon, color: style.color, size: 34.sp),
                ),
                SizedBox(height: 16.h),
                if (title != null && title.isNotEmpty) ...[
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyles.font18PrimaryBold(context),
                  ),
                  SizedBox(height: 8.h),
                ],
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyles.font14DarkGreenSemiBold(context),
                ),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    if (negActionName != null)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            negAction?.call();
                          },
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            side: const BorderSide(color: AppColors.primary),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: Text(
                            negActionName,
                            style: TextStyles.font14DarkGreenSemiBold(context),
                          ),
                        ),
                      ),
                    if (negActionName != null && posActionName != null)
                      SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          posAction?.call();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: style.color,
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(
                          posActionName ?? 'OK',
                          style: TextStyles.font16WhiteSemiBold(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    ).then((_) => _isMessageVisible = false);
  }
}