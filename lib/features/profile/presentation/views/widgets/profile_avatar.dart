import 'dart:io';

import 'package:bookly/constants.dart';
import 'package:bookly/core/helpers/show_snack_bar.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:bookly/core/widgets/custom_loading_indicator.dart';
import 'package:bookly/features/profile/presentation/view_models/profile_avatar_cubit/profile_avatar_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileAvatarCubit, ProfileAvatarState>(
      listener: (context, state) {
        if (state is ProfileAvatarError) {
          showSnackBar(
            context,
            title: state.errorMessage,
            backgroundColor: const Color.fromARGB(255, 202, 34, 22),
          );
        }
      },
      builder: (context, state) {
        if (state is ProfileAvatarLoading) {
          return const CustomLoadingIndicator();
        } else if (state is ProfileAvatarSuccess) {
          return Column(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [kPrimaryColor, kPrimaryColor.withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: kPrimaryColor.withOpacity(0.3),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: state.profileAvatarModel.imagePath != null
                      ? Image.file(
                          File(state.profileAvatarModel.imagePath!),
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              'assets/images/person.png',
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            );
                          },
                        )
                      : Image.asset(
                          'assets/images/person.png',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                '${state.profileAvatarModel.firstName} ${state.profileAvatarModel.lastName}',
                style: Styles.textStyle20.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                state.profileAvatarModel.email,
                style: Styles.textStyle14.copyWith(
                  color: kTextColor2,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
