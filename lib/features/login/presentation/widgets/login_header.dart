import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        CircleAvatar(
          backgroundColor: const Color(0xffF5F6FA),
          child: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ),
        const SizedBox(height: 40),
        Center(
          child: Column(
            children: [
              Text(
                'Welcome',
                style: TextStyles.font28BlackSemiBold,
              ),
              const SizedBox(height: 8),
              Text(
                'Please enter your data to continue',
                style: TextStyles.font15TextGreyRegular,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
