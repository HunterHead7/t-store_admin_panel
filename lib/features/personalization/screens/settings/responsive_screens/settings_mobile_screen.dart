import 'package:flutter/material.dart';
import 'package:yt_ecommerce_admin_panel/features/personalization/screens/settings/widgets/settings_form.dart';

import '../../../../../common/widgets/breadcrumbs/breadcrumb_with_heading.dart';
import '../../../../../utils/constants/sizes.dart';
import '../widgets/image_meta.dart';

class SettingsMobileScreen extends StatelessWidget {
  const SettingsMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TBreadcrumbsWithHeading(
                heading: 'Settings', breadcrumbItems: ['Settings']),
            SizedBox(
              height: TSizes.spaceBtwSections,
            ),

            // Body
            Column(
              children: [
                // Profile Pic and Meta
                ImageAndMeta(),
                SizedBox(
                  width: TSizes.spaceBtwSections,
                ),

                // Form
                SettingsForm(),
              ],
            )
          ],
        ),
      ),
    );
  }
}
