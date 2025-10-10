import 'package:blocshop/core/routing/routes.dart';
import 'package:blocshop/features/login/presentation/logic/login_cubit.dart';
import 'package:blocshop/features/login/presentation/logic/login_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginBlocListener extends StatelessWidget {

  const LoginBlocListener({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginStates>(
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
                    child: SizedBox.shrink(),
    );
  }
}
