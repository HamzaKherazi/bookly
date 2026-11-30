import 'package:bookly/core/helpers/show_snack_bar.dart';
import 'package:bookly/core/widgets/custom_button.dart';
import 'package:bookly/core/widgets/custom_loading_indicator.dart';
import 'package:bookly/features/profile/presentation/view_models/profile_image_cubit/profile_image_cubit.dart';
import 'package:bookly/features/profile/presentation/view_models/profile_info_cubit/profile_info_cubit.dart';
import 'package:bookly/features/profile/presentation/views/widgets/profile_image.dart';
import 'package:bookly/features/profile/presentation/views/widgets/profile_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfileViewBody extends StatefulWidget {
  const EditProfileViewBody({super.key});

  @override
  State<EditProfileViewBody> createState() => _EditProfileViewBodyState();
}

class _EditProfileViewBodyState extends State<EditProfileViewBody> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileInfoCubit, ProfileInfoState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          showSnackBar(context, title: state.errorMessage!);
          return;
        }
        if (state.hasLoaded) {
          _firstNameController.text = state.profileInfo.firstName;
          _lastNameController.text = state.profileInfo.lastName;
          _emailController.text = state.profileInfo.email;
          _phoneController.text = state.profileInfo.phone;
        }
        if (state.hasUpdated) {
          context.read<ProfileImageCubit>().reset();
          showSnackBar(
            context,
            title: 'Profile updated successfully',
            backgroundColor: const Color.fromARGB(169, 21, 161, 105),
          );
        }
      },
      builder: (context, state) {
        var profileInfoState = state;
        if (state.isLoading) {
          return const Center(child: CustomLoadingIndicator());
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const SizedBox(height: 16),
                ProfileImage(imageUrl: profileInfoState.profileInfo.imagePath),
                const SizedBox(height: 32),

                // First Name & Last Name - Row Layout
                Row(
                  children: [
                    Expanded(
                      child: ProfileTextField(
                        controller: _firstNameController,
                        label: 'First Name',
                        hintText: 'first name',
                        icon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'First name required';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ProfileTextField(
                        controller: _lastNameController,
                        label: 'Last Name',
                        hintText: 'last name',
                        icon: Icons.person_outline,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Last name required';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Email
                ProfileTextField(
                  controller: _emailController,
                  label: 'Email Address',
                  hintText: 'your@email.com',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    final emailRegex = RegExp(
                      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                    );
                    if (!emailRegex.hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Phone
                ProfileTextField(
                  controller: _phoneController,
                  label: 'Phone Number',
                  hintText: '+1 234 567 8900',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your phone number';
                    }
                    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
                    if (digitsOnly.length < 10) {
                      return 'Please enter a valid phone number';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 32),

                SizedBox(
                  height: 50,
                  child: CustomButton(
                    title: 'Update Profile',
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;

                      final imageState = context
                          .read<ProfileImageCubit>()
                          .state;

                      var newImageUrl = imageState is ProfileImageSelected
                          ? imageState.imagePath
                          : profileInfoState.profileInfo.imagePath;

                      newImageUrl = imageState is ProfileImageRemoved
                          ? null
                          : newImageUrl;

                      final hasInfoChanged =
                          _firstNameController.text.trim() !=
                              profileInfoState.profileInfo.firstName ||
                          _lastNameController.text.trim() !=
                              profileInfoState.profileInfo.lastName ||
                          _emailController.text.trim() !=
                              profileInfoState.profileInfo.email ||
                          _phoneController.text.trim() !=
                              profileInfoState.profileInfo.phone;

                      final hasImageChanged =
                          imageState is ProfileImageSelected ||
                          imageState is ProfileImageRemoved;

                      if (!hasInfoChanged && !hasImageChanged) return;

                      await context.read<ProfileInfoCubit>().updateProfileInfo(
                        firstName: _firstNameController.text.trim(),
                        lastName: _lastNameController.text.trim(),
                        email: _emailController.text.trim(),
                        phone: _phoneController.text.trim(),
                        imageUrl: newImageUrl,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
