import 'dart:io';

import 'package:bookly/constants.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:bookly/features/profile/presentation/view_models/profile_image_cubit/profile_image_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({super.key, required this.imageUrl});

  final String? imageUrl;

  Future<void> pickImage(BuildContext context, ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(
        source: source,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 90,
      );

      if (image != null && context.mounted) {
        context.read<ProfileImageCubit>().setProfileImage(image.path);
      }
    } catch (e) {
      //implement later
    }
  }

  void showImageOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text('Choose from Gallery', style: Styles.textStyle14),
              onTap: () {
                Navigator.pop(sheetContext);
                pickImage(context, ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text('Take Photo', style: Styles.textStyle14),
              onTap: () {
                Navigator.pop(sheetContext);
                pickImage(context, ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title: Text('Remove Photo', style: Styles.textStyle14),
              onTap: () {
                Navigator.pop(sheetContext);
                context.read<ProfileImageCubit>().removeProfileImage();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileImageCubit, ProfileImageState>(
      builder: (context, state) {
        ImageProvider imageProvider;

        if (state is ProfileImageSelected) {
          imageProvider = FileImage(File(state.imagePath));
        } else if (state is ProfileImageRemoved) {
          imageProvider = const AssetImage('assets/images/person.png');
        } else if (imageUrl != null && imageUrl!.isNotEmpty) {
          imageProvider = FileImage(File(imageUrl!));
        } else {
          imageProvider = const AssetImage('assets/images/person.png');
        }

        return GestureDetector(
          onTap: () => showImageOptions(context),
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: kPrimaryColor, width: 3),
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: kPrimaryColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
