part of 'profile_image_cubit.dart';

@immutable
sealed class ProfileImageState {}

final class ProfileImageInitial extends ProfileImageState {}

final class ProfileImageSelected extends ProfileImageState {
  final String imagePath;

  ProfileImageSelected(this.imagePath);
}

final class ProfileImageRemoved extends ProfileImageState {}
