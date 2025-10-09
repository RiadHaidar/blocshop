import 'package:blocshop/core/routing/routes.dart';
import 'package:blocshop/core/widgets/terms_and_conditions_text.dart';
import 'package:blocshop/features/login/presentation/logic/login_cubit.dart';
import 'package:blocshop/features/login/presentation/logic/login_states.dart';
import 'package:blocshop/features/login/presentation/widgets/email_and_password_fields.dart';
import 'package:blocshop/features/login/presentation/widgets/login_header.dart';
import 'package:blocshop/features/login/presentation/widgets/remember_me_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Login Header (Back button + Welcome text)
                const LoginHeader(),
                const SizedBox(height: 120),
                // Email and Password Fields
                EmailAndPasswordFields(
                  emailController: _emailController,
                  passwordController: _passwordController,
                ),
                const SizedBox(height: 16),
                // Forgot password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // TODO: Implement forgot password
                    },
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Remember me toggle
                RememberMeRow(
                  value: _rememberMe,
                  onChanged: (value) {
                    setState(() {
                      _rememberMe = value;
                    });
                  },
                ),
                const SizedBox(height: 60),
                // Terms and Conditions
                const TermsAndConditionsText(),
                const SizedBox(height: 24),
                // Login button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<LoginCubit>().login(_emailController.text, _passwordController.text);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple.shade400,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),


                  BlocListener<LoginCubit, LoginStates>(
                    listener: (context, state) {
                      if (state is LoginLoadingState) {
                        // Show loading indicator
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) => const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      } else if (state is LoginSuccessState) {
                        // Close loading dialog
                        context.pop();
                        // Show success message
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Login successful!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        // Navigate to home screen using GoRouter
                        context.go(Routes.home);
                      } else if (state is LoginFailureState) {
                        // Close loading dialog if open
                        if (context.canPop()) {
                          context.pop();
                        }
                        // Show error message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.message),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    child: const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
