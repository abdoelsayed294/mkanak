import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/store/presentation/widgets/store_cart_bar.dart';
import 'package:mkanak/features/store/presentation/widgets/store_category_tabs.dart';
import 'package:mkanak/features/store/presentation/widgets/store_header_card.dart';
import 'package:mkanak/features/store/data/models/store_product_model.dart';
import 'package:mkanak/features/store/presentation/widgets/store_product_card.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  String _selectedCategory = StoreProductModel.categories.first;
  final Map<String, int> _quantities = {
    for (final product in StoreProductModel.dummyProducts) product.id: 1,
  };

  int _cartItemCount = 3;
  double _cartTotal = 314.00;

  List<StoreProductModel> get _visibleProducts {
    if (_selectedCategory == 'Popular') {
      return StoreProductModel.dummyProducts;
    }
    return StoreProductModel.dummyProducts
        .where((item) => item.category == _selectedCategory)
        .toList();
  }

  void _incrementQuantity(String productId) {
    setState(() {
      _quantities[productId] = (_quantities[productId] ?? 1) + 1;
    });
  }

  void _decrementQuantity(String productId) {
    final current = _quantities[productId] ?? 1;
    if (current <= 1) return;
    setState(() {
      _quantities[productId] = current - 1;
    });
  }

  void _addToCart(StoreProductModel product) {
    final qty = _quantities[product.id] ?? 1;
    setState(() {
      _cartItemCount += qty;
      _cartTotal += product.price * qty;
    });
  }

  @override
  Widget build(BuildContext context) {
    final products = _visibleProducts;

    return Scaffold(
      backgroundColor: AppColors.bg,
      bottomNavigationBar: StoreCartBar(
        itemCount: _cartItemCount,
        totalPrice: _cartTotal,
        storeName: 'Metro Market Zamalek',
        onViewCartTap: () {},
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: StoreHeaderCard(
              onBackTap: () => Navigator.of(context).maybePop(),
              onShareTap: () {},
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 18.h)),
          SliverToBoxAdapter(
            child: StoreCategoryTabs(
              categories: StoreProductModel.categories,
              selectedCategory: _selectedCategory,
              onSelectCategory: (category) {
                setState(() {
                  _selectedCategory = category;
                });
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 12.h),
              child: Text(
                _selectedCategory == 'Popular'
                    ? 'Daily Essentials'
                    : _selectedCategory,
                style: TextStyles.font16BlackSemiBold(context),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = products[index];
                  return StoreProductCard(
                    product: product,
                    quantity: _quantities[product.id] ?? 1,
                    onIncrement: () => _incrementQuantity(product.id),
                    onDecrement: () => _decrementQuantity(product.id),
                    onAddToCart: () => _addToCart(product),
                  );
                },
                childCount: products.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12.h,
                crossAxisSpacing: 12.w,
                childAspectRatio: 0.57,
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),
        ],
      ),
    );
  }
}
