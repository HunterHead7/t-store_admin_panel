import 'package:flutter/material.dart';
import 'package:yt_ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumb_with_heading.dart';
import 'package:yt_ecommerce_admin_panel/features/personalization/models/user_model.dart';
import 'package:yt_ecommerce_admin_panel/routes/routes.dart';
import 'package:yt_ecommerce_admin_panel/utils/constants/sizes.dart';

import '../widgets/customer_info.dart';
import '../widgets/customer_orders.dart';
import '../widgets/shipping_address.dart';

class CustomerDetailMobileScreen extends StatelessWidget {
  const CustomerDetailMobileScreen({super.key, required this.customer});

  final UserModel customer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumbs
              TBreadcrumbsWithHeading(
                  heading: customer.fullName,
                  breadcrumbItems: const [TRoutes.customers, 'Details']),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              // Customer Info
              CustomerInfo(customer: customer),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              // Shipping Address
              const ShippingAddress(),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              // Left Side Customer Orders
              const CustomerOrders()
            ],
          ),
        ),
      ),
    );
  }
}
