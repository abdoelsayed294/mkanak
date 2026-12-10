import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/helpers/spacing.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/order_flow/presentation/widgets/cart_custom_app_bar.dart';
import 'package:mkanak/features/order_flow/presentation/widgets/cart_item.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CartCustomAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(8),
              Text(
                'Cart Items (6)',
                style: TextStyles.font16BlackSemiBold(context),
              ),
              verticalSpace(8),
              CartItem(),
            ],
          ),
        ),
      ),
    );
  }
}
