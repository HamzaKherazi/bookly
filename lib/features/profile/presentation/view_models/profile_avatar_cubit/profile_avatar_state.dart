part of 'profile_avatar_cubit.dart';

@immutable
sealed class ProfileAvatarState {}

final class ProfileAvatarInitial extends ProfileAvatarState {}

final class ProfileAvatarLoading extends ProfileAvatarState {}

final class ProfileAvatarSuccess extends ProfileAvatarState {
  final ProfileAvatarModel profileAvatarModel;

  ProfileAvatarSuccess(this.profileAvatarModel);
}

final class ProfileAvatarError extends ProfileAvatarState {
  final String errorMessage;

  ProfileAvatarError(this.errorMessage);
}
