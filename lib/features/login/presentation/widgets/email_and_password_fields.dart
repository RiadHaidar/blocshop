import 'package:blocshop/core/theming/colors.dart';
import 'package:blocshop/core/theming/styles.dart';
import 'package:flutter/material.dart';

class EmailAndPasswordFields extends StatefulWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const EmailAndPasswordFields({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  State<EmailAndPasswordFields> createState() => _EmailAndPasswordFieldsState();
}

class _EmailAndPasswordFieldsState extends State<EmailAndPasswordFields> {
  bool _isPasswordVisible = false;
  bool _isEmailValid = false;
  bool _isPasswordStrong = false;

  @override
  void initState() {
    super.initState();
    widget.emailController.addListener(_validateEmail);
    widget.passwordController.addListener(_validatePassword);
  }

  @override
  void dispose() {
    widget.emailController.removeListener(_validateEmail);
    widget.passwordController.removeListener(_validatePassword);
    super.dispose();
  }

  void _validateEmail() {
    final email = widget.emailController.text;
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    setState(() {
      _isEmailValid = emailRegex.hasMatch(email);
    });
  }

  void _validatePassword() {
    final password = widget.passwordController.text;
    final hasUppercase = password.contains(RegExp(r'[A-Z]'));
    final hasLowercase = password.contains(RegExp(r'[a-z]'));
    final hasDigit = password.contains(RegExp(r'[0-9]'));
    final hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    final hasMinLength = password.length >= 8;

    setState(() {
      _isPasswordStrong = hasUppercase &&
          hasLowercase &&
          hasDigit &&
          hasSpecialChar &&
          hasMinLength;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Email Field
        Text(
          'Email',
          style: TextStyles.font13TextGreyRegular,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: 'Enter your email address',
            hintStyle: TextStyles.font15TextGreyRegular,
            suffixIcon: _isEmailValid
                ? const Icon(
                    Icons.check,
                    color: Colors.green,
                  )
                : null,
            border: const UnderlineInputBorder(),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: ColorsManager.primary),
            ),
          ),
        ),
        const SizedBox(height: 32),
        // Password Field
        Text(
          'Password',
          style: TextStyles.font13TextGreyRegular,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.passwordController,
          obscureText: !_isPasswordVisible,
          decoration: InputDecoration(
            hintText: 'Enter your password',
            hintStyle: TextStyles.font15TextGreyRegular,
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_isPasswordStrong)
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      'Strong',
                      style: TextStyles.font13TextGreyRegular.copyWith(
                        color: Colors.green,
                      ),
                    ),
                  ),
                IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ],
            ),
            border: const UnderlineInputBorder(),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: ColorsManager.primary),
            ),
          ),
        ),
      ],
    );
  }
}
