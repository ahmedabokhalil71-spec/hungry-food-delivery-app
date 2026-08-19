import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/core/utils/app_colors.dart';
import 'package:food_app/core/widegt/custom_elevated_button.dart';
import 'package:food_app/core/widegt/custom_text_form_field.dart';
import 'package:food_app/features/auth/presentation/controller/auth_bloc.dart';
import 'package:food_app/features/auth/presentation/controller/auth_event.dart';
import 'package:food_app/features/auth/presentation/controller/auth_state.dart';
import 'package:food_app/features/auth/presentation/screens/login_screen.dart';
import 'package:gap/gap.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthBloc>(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(child: Image.asset("assets/logo/Hungry_.png")),
                  Gap(35),
                  CustomTextFormField(
                    hintText: "Enter Your Name",
                    controller: nameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  Gap(20),
                  CustomTextFormField(
                    hintText: "Enter Your Email",
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your email';
                      }

                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );

                      if (!emailRegex.hasMatch(value.trim())) {
                        return 'Please enter a valid email';
                      }

                      return null;
                    },
                  ),
                  Gap(20),
                  CustomTextFormField(
                    hintText: "Enter Your Password",
                    controller: passwordController,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your password';
                      }

                      if (value.trim().length < 6) {
                        return 'Password must be at least 6 characters';
                      }

                      return null;
                    },
                  ),
                  Gap(25),
                  BlocConsumer<AuthBloc, AuthState>(
                    listener: (context, state) {
                      switch (state) {
                        case AuthSuccess():
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => LoginScreen()),
                          );
                        case AuthFailure(:final message):
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(message)));
                        default:
                          break;
                      }
                    },
                    builder: (context, state) {
                      switch (state) {
                        case AuthLoading():
                          return const SizedBox(
                            width: 200,
                            height: 55,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            ),
                          );
                        default:
                          return CustomElevatedButton(
                            text: 'Sign Up',
                            width: 200,
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                  RegisterEvent(
                                    name: nameController.text.trim(),
                                    email: emailController.text.trim(),
                                    password: passwordController.text.trim(),
                                  ),
                                );
                              }
                            },
                          );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
