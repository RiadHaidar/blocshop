import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';
import 'package:flutter/material.dart';

class TermsAndConditionsText extends StatelessWidget {
  const TermsAndConditionsText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyles.font12TextGreyRegular,
          children: const [
            TextSpan(
              text: 'By connecting your account confirm that you agree\nwith our ',
            ),
            TextSpan(
              text: 'Term and Condition',
              style: TextStyle(
                color: ColorsManager.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
