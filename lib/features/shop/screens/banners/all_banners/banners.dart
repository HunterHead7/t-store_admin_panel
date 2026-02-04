import 'package:flutter/material.dart';
import 'package:yt_ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/banners/all_banners/responsive_screen/banners_desktop_screen.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/banners/all_banners/responsive_screen/banners_mobile_screen.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/banners/all_banners/responsive_screen/banners_tablet_screen.dart';

class BannersScreen extends StatelessWidget {
  const BannersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TSiteTemplate(
      desktop: BannersDesktopScreen(),
      tablet: BannersTabletScreen(),
      mobile: BannersMobileScreen(),
    );
  }
}
