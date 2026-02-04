import 'package:get/get.dart';
import 'package:yt_ecommerce_admin_panel/features/authentication/screens/forget_password/forget_password.dart';
import 'package:yt_ecommerce_admin_panel/features/authentication/screens/reset_password/reset_password.dart';
import 'package:yt_ecommerce_admin_panel/features/media/screens/media/media.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/customer/all_customers/customers.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/order/all_orders/orders.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/product/all_product/products.dart';
import 'package:yt_ecommerce_admin_panel/routes/routes_middleware.dart';

import '../features/authentication/screens/login/login.dart';
import '../features/personalization/screens/profile/profile.dart';
import '../features/personalization/screens/settings/settings.dart';
import '../features/shop/screens/banners/all_banners/banners.dart';
import '../features/shop/screens/banners/create_banner/create_banner.dart';
import '../features/shop/screens/banners/edit_banner/edit_banner.dart';
import '../features/shop/screens/brand/all_brands/brands.dart';
import '../features/shop/screens/brand/create_brand/create_brand.dart';
import '../features/shop/screens/brand/edit_brand/edit_brand.dart';
import '../features/shop/screens/category/all_categories/categories.dart';
import '../features/shop/screens/category/create_category/create_category.dart';
import '../features/shop/screens/category/edit_category/edit_category.dart';
import '../features/shop/screens/customer/customer_detail/customer_detail_screen.dart';
import '../features/shop/screens/dashboard/dashboard.dart';
import '../features/shop/screens/order/orders_detail/order_detail.dart';
import '../features/shop/screens/product/create_product/create_product.dart';
import '../features/shop/screens/product/edit_product/edit_product.dart';
import 'routes.dart';

class TAppRoute {
  static final List<GetPage> pages = [
    GetPage(name: TRoutes.login, page: () => const LoginScreen()),
    GetPage(
        name: TRoutes.forgetPassword, page: () => const ForgetPasswordScreen()),
    GetPage(
        name: TRoutes.resetPassword, page: () => const ResetPasswordScreen()),
    GetPage(
        name: TRoutes.dashboard,
        page: () => const DashboardScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.media,
        page: () => const MediaScreen(),
        middlewares: [TRouteMiddleware()]),

    // Categories
    GetPage(
        name: TRoutes.categories,
        page: () => const CategoriesScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.createCategory,
        page: () => const CreateCategoryScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.editCategory,
        page: () => const EditCategoryScreen(),
        middlewares: [TRouteMiddleware()]),

    // Brands
    GetPage(
        name: TRoutes.brands,
        page: () => const BrandsScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.createBrand,
        page: () => const CreateBrandScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.editBrand,
        page: () => const EditBrandScreen(),
        middlewares: [TRouteMiddleware()]),

    // Banners
    GetPage(
        name: TRoutes.banners,
        page: () => const BannersScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.createBanner,
        page: () => const CreateBannerScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.editBanner,
        page: () => const EditBannerScreen(),
        middlewares: [TRouteMiddleware()]),

    // Products
    GetPage(
        name: TRoutes.products,
        page: () => const ProductsScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.createProduct,
        page: () => const CreateProductScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.editProduct,
        page: () => const EditProductScreen(),
        middlewares: [TRouteMiddleware()]),

    // Customers
    GetPage(
        name: TRoutes.customers,
        page: () => const CustomersScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.customerDetails,
        page: () => const CustomerDetailScreen(),
        middlewares: [TRouteMiddleware()]),

    // Orders
    GetPage(
        name: TRoutes.orders,
        page: () => const OrdersScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.orderDetails,
        page: () => const OrderDetailScreen(),
        middlewares: [TRouteMiddleware()]),

    // Settings
    GetPage(
        name: TRoutes.settings,
        page: () => const SettingsScreen(),
        middlewares: [TRouteMiddleware()]),
    GetPage(
        name: TRoutes.profile,
        page: () => const ProfileScreen(),
        middlewares: [TRouteMiddleware()]),
  ];
}
