import 'package:flutter/material.dart';

import 'package:yt_ecommerce_admin_panel/common/styles/spacing_styles.dart';
import 'package:yt_ecommerce_admin_panel/common/widgets/layouts/templates/login_template.dart';

import 'package:yt_ecommerce_admin_panel/utils/constants/sizes.dart';

import '../../../../../utils/constants/colors.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';

class LoginScreenDesktopTablet extends StatelessWidget {
  const LoginScreenDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return const TLoginTemplate(
      child: Column(
        children: [
          // Header
          TLoginHeader(),

          // Form
          TLoginForm(),
        ],
      ),
    );
  }
}
