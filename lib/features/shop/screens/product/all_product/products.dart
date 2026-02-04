import 'package:flutter/material.dart';
import 'package:yt_ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/product/all_product/responsive_screens/product_desktop_screen.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/product/all_product/responsive_screens/product_mobile_screen.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/product/all_product/responsive_screens/product_tablet_screen.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TSiteTemplate(
      desktop: ProductDesktopScreen(),
      tablet: ProductTabletScreen(),
      mobile: ProductMobileScreen(),
    );
  }
}
