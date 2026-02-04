import 'package:flutter/material.dart';
import 'package:yt_ecommerce_admin_panel/features/shop/screens/brand/edit_brand/widgets/edit_brand_form.dart';

import '../../../../../../common/widgets/breadcrumbs/breadcrumb_with_heading.dart';
import '../../../../../../routes/routes.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../models/brand_model.dart';

class EditBrandDesktopScreen extends StatelessWidget {
  const EditBrandDesktopScreen({super.key, required this.brand});

  final BrandModel brand;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumbs
            const TBreadcrumbsWithHeading(
                returnToPreviousScreen: true,
                heading: 'Update Brand',
                breadcrumbItems: [TRoutes.categories, 'Update Brand']),
            const SizedBox(
              height: TSizes.spaceBtwSections,
            ),

            // Form
            EditBrandForm(
              brand: brand,
            ),
          ],
        ),
      ),
    );
  }
}
