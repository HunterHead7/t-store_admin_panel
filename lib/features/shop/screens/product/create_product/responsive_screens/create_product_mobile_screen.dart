import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yt_ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumb_with_heading.dart';
import 'package:yt_ecommerce_admin_panel/routes/routes.dart';
import 'package:yt_ecommerce_admin_panel/utils/constants/sizes.dart';

import '../../../../../../common/widgets/containers/rounded_container.dart';
import '../../../../controllers/product/product_images_controlller.dart';
import '../widgets/additional_images.dart';
import '../widgets/attributes_widget.dart';
import '../widgets/bottom_navigation_widget.dart';
import '../widgets/brand_widget.dart';
import '../widgets/categories_widget.dart';
import '../widgets/product_type_widget.dart';
import '../widgets/stock_pricing_widget.dart';
import '../widgets/thumbnail_widget.dart';
import '../widgets/title_description.dart';
import '../widgets/variations_widget.dart';
import '../widgets/visibility_widget.dart';

class CreateProductMobileScreen extends StatelessWidget {
  const CreateProductMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductImagesController());
    return Scaffold(
      bottomNavigationBar: const ProductBottomNavigationButtons(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumbs
              const TBreadcrumbsWithHeading(
                  heading: 'Create Product',
                  breadcrumbItems: [TRoutes.products, 'Create Product']),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              // Create Product
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ProductTitleAndDescription(),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  // Stock & Pricing
                  TRoundedContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Heading
                        Text(
                          'Stock & Pricing',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(
                          height: TSizes.spaceBtwItems,
                        ),

                        // Product Type
                        const ProductTypeWidget(),
                        const SizedBox(
                          height: TSizes.spaceBtwInputFields,
                        ),

                        // Stock
                        const ProductStockAndPricing(),
                        const SizedBox(
                          height: TSizes.spaceBtwSections,
                        ),

                        // Attributes
                        const ProductAttributes(),
                        const SizedBox(
                          height: TSizes.spaceBtwSections,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  // Variation
                  const ProductVariations(),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  // Sidebar
                  const ProductThumbnailImage(),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  // Product Images
                  TRoundedContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'All Product Images',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(
                          height: TSizes.spaceBtwItems,
                        ),
                        ProductAdditionalImages(
                          additionalProductImagesURLs:
                              controller.additionalProductImagesUrls,
                          onTapToAddImages: () =>
                              controller.selectMultipleProductImages(),
                          onTapToRemoveImage: (index) =>
                              controller.removeImage(index),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  // Product Brand
                  // Product Brands
                  const ProductBrand(),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  // Product Categories
                  const ProductCategories(),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  // Product Visibility
                  const ProductVisibilityWidget(),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
