import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../common/widgets/breadcrumbs/breadcrumb_with_heading.dart';
import '../../../../../../common/widgets/containers/rounded_container.dart';
import '../../../../../../common/widgets/data_table/table_header.dart';
import '../../../../../../common/widgets/loaders/loader_animation.dart';
import '../../../../../../routes/routes.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../controllers/product/product_controller.dart';
import '../table/products_table.dart';

class ProductMobileScreen extends StatelessWidget {
  const ProductMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumbs
              const TBreadcrumbsWithHeading(
                  heading: 'Products', breadcrumbItems: ['Products']),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              // Table Body
              Obx(
                () {
                  // Show Loader
                  if (controller.isLoading.value) {
                    return const TLoaderAnimation();
                  }
                  return TRoundedContainer(
                    child: Column(
                      children: [
                        // Table Header
                        TTableHeader(
                          buttonText: 'Add Product',
                          onPressed: () => Get.toNamed(TRoutes.createProduct),
                          searchOnChanged: (query) =>
                              controller.searchQuery(query),
                        ),
                        const SizedBox(
                          height: TSizes.spaceBtwItems,
                        ),

                        // Table
                        const ProductsTable(),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
