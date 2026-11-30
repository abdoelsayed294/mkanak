import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';

class AcceptTermsCheckbox extends FormField<bool> {
  AcceptTermsCheckbox({
    super.key,
    super.validator,
    ValueChanged<bool>? onChanged,
  }) : super(
         initialValue: false,
         builder: (state) {
           final context = state.context;

           void toggle() {
             final value = !(state.value ?? false);
             state.didChange(value);
             onChanged?.call(value);
           }

           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Row(
                 mainAxisSize: MainAxisSize.min,
                 children: [
                   SizedBox(
                     width: 24.w,
                     height: 24.h,
                     child: Checkbox(
                       value: state.value ?? false,
                       onChanged: (_) => toggle(),
                       activeColor: AppColors.primary,
                       side: BorderSide(
                         color: state.hasError
                             ? AppColors.rRed
                             : AppColors.primary,
                         width: 1.5,
                       ),
                       shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(5.r),
                       ),
                       visualDensity: VisualDensity.compact,
                     ),
                   ),
                   SizedBox(width: 8.w),
                   GestureDetector(
                     onTap: toggle,
                     child: Text(
                       'Accept All Terms',
                       style: TextStyles.font12PrimarySemiBold(context),
                     ),
                   ),
                 ],
               ),
               if (state.hasError)
                 Padding(
                   padding: EdgeInsets.only(top: 6.h),
                   child: Text(
                     state.errorText!,
                     style: TextStyles.font12GrayMid(
                       context,
                     ).copyWith(color: AppColors.rRed),
                   ),
                 ),
             ],
           );
         },
       );
}