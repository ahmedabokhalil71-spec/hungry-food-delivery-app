import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:food_app/features/profile/presentation/controller/bloc/profile_bloc.dart';
import 'package:food_app/features/profile/presentation/controller/bloc/profile_event.dart';
import 'package:food_app/features/profile/presentation/controller/bloc/profile_state.dart';

import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/core/utils/app_colors.dart';
import 'package:food_app/core/widegt/custim_textfauld_profile.dart';
import 'package:food_app/core/widegt/custom_elevated_button.dart';

import 'package:food_app/features/auth/presentation/controller/auth_bloc.dart';
import 'package:food_app/features/auth/presentation/controller/auth_event.dart';
import 'package:food_app/features/auth/presentation/controller/auth_state.dart';
import 'package:food_app/features/auth/presentation/screens/login_screen.dart';

import 'package:gap/gap.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // ============================================================
  // Controllers
  // ============================================================

  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController addressController = TextEditingController();

  final ImagePicker _imagePicker = ImagePicker();

  // ============================================================
  // Selected Image
  // ============================================================

  File? selectedImage;

  // Image URL coming from Supabase
  String? profileImageUrl;

  // ============================================================
  // Pick Image
  // ============================================================

  Future<void> pickImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1000,
      );

      if (image == null) return;

      setState(() {
        selectedImage = File(image.path);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to select image: $e')));
    }
  }

  // ============================================================
  // Dispose
  // ============================================================

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    addressController.dispose();

    super.dispose();
  }

  // ============================================================
  // Build
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ========================================================
        // Profile Bloc
        // ========================================================
        BlocProvider<ProfileBloc>(
          create: (_) => sl<ProfileBloc>()..add(const GetProfileEvent()),
        ),

        // ========================================================
        // Auth Bloc
        // ========================================================
        BlocProvider<AuthBloc>(create: (_) => sl<AuthBloc>()),
      ],

      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          // ======================================================
          // Logout Success
          // ======================================================

          switch (state) {
            case AuthSuccess():
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                (route) => false,
              );

            // ====================================================
            // Logout Failure
            // ====================================================

            case AuthFailure(:final message):
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(message)));

            default:
              break;
          }
        },

        child: Scaffold(
          appBar: AppBar(
            title: const Text(
              'Profile',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            elevation: 0,
          ),

          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),

              child: BlocConsumer<ProfileBloc, ProfileState>(
                listener: (context, state) {
                  // ==================================================
                  // Profile Success
                  // ==================================================

                  switch (state) {
                    case ProfileSuccess(:final profile):
                      nameController.text = profile.name;

                      emailController.text = profile.email;

                      addressController.text = profile.address ?? '';

                      profileImageUrl = profile.imageUrl;

                      if (mounted) {
                        setState(() {});
                      }

                    // ==================================================
                    // Profile Failure
                    // ==================================================

                    case ProfileFailure(:final message):
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(message)));

                    default:
                      break;
                  }
                },

                builder: (context, state) {
                  // ==================================================
                  // Loading
                  // ==================================================

                  if (state is ProfileLoading) {
                    return const SizedBox(
                      height: 500,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  // ==================================================
                  // Profile Screen
                  // ==================================================

                  return Column(
                    children: [
                      // ==================================================
                      // Profile Image
                      // ==================================================
                      Stack(
                        children: [
                          Container(
                            height: 120,
                            width: 120,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),

                              border: Border.all(
                                color: AppColors.primary,
                                width: 2,
                              ),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),

                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(23),

                              child: _buildProfileImage(),
                            ),
                          ),

                          // ==================================================
                          // Camera Button
                          // ==================================================
                          Positioned(
                            bottom: 0,
                            right: 0,

                            child: GestureDetector(
                              onTap: pickImage,

                              child: Container(
                                height: 40,
                                width: 40,

                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,

                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),

                                child: const Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Gap(15),

                      // ==================================================
                      // Change Profile Picture
                      // ==================================================
                      GestureDetector(
                        onTap: pickImage,

                        child: Text(
                          'Change Profile Picture',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const Gap(40),

                      // ==================================================
                      // Name
                      // ==================================================
                      CustomTextField(
                        labelText: 'Name',
                        controller: nameController,
                      ),

                      const Gap(25),

                      // ==================================================
                      // Email
                      // ==================================================
                      CustomTextField(
                        labelText: 'Email',
                        controller: emailController,
                      ),

                      const Gap(25),

                      // ==================================================
                      // Address
                      // ==================================================
                      CustomTextField(
                        labelText: 'Address',
                        controller: addressController,
                      ),

                      const Gap(70),

                      // ==================================================
                      // Buttons
                      // ==================================================
                      BlocBuilder<ProfileBloc, ProfileState>(
                        builder: (context, state) {
                          // --------------------------------------------
                          // Update Loading
                          // --------------------------------------------

                          if (state is ProfileLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }

                          return Row(
                            children: [
                              // ==================================================
                              // Edit Profile
                              // ==================================================
                              Expanded(
                                child: CustomElevatedButton(
                                  text: 'Edit Profile',

                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),

                                  backgroundColor: AppColors.primary,

                                  onPressed: () {
                                    context.read<ProfileBloc>().add(
                                      UpdateProfileEvent(
                                        name: nameController.text.trim(),

                                        email: emailController.text.trim(),

                                        address: addressController.text.trim(),

                                        password: '',

                                        image: selectedImage,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              const Gap(15),

                              // ==================================================
                              // Logout
                              // ==================================================
                              Expanded(
                                child: CustomElevatedButton(
                                  text: 'Log Out',

                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),

                                  backgroundColor: AppColors.primary,

                                  onPressed: () {
                                    context.read<AuthBloc>().add(LogoutEvent());
                                  },
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // Build Profile Image
  // ============================================================

  Widget _buildProfileImage() {
    // ------------------------------------------------------------
    // New selected image
    // ------------------------------------------------------------

    if (selectedImage != null) {
      return Image.file(selectedImage!, fit: BoxFit.cover);
    }

    // ------------------------------------------------------------
    // Image from Supabase
    // ------------------------------------------------------------

    if (profileImageUrl != null && profileImageUrl!.isNotEmpty) {
      return Image.network(
        profileImageUrl!,
        fit: BoxFit.cover,

        errorBuilder: (context, error, stackTrace) {
          return Image.asset("assets/image/image 5.png", fit: BoxFit.cover);
        },
      );
    }

    // ------------------------------------------------------------
    // Default Image
    // ------------------------------------------------------------

    return Image.asset("assets/image/image 5.png", fit: BoxFit.cover);
  }
}
