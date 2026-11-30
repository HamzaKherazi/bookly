part of 'profile_info_cubit.dart';

@immutable
class ProfileInfoState {
  final ProfileInfoModel profileInfo;
  final bool isLoading;
  final bool hasLoaded;
  final bool hasUpdated;
  final String? errorMessage;

  const ProfileInfoState({
    this.profileInfo = const ProfileInfoModel(
      firstName: '',
      lastName: '',
      email: '',
      phone: '',
      imagePath: '',
    ),
    this.isLoading = false,
    this.hasLoaded = false,
    this.hasUpdated = false,
    this.errorMessage,
  });

  ProfileInfoState copyWith({
    ProfileInfoModel? profileInfo,
    bool? isLoading,
    bool? hasLoaded,
    bool? hasUpdated,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProfileInfoState(
      profileInfo: profileInfo ?? this.profileInfo,
      isLoading: isLoading ?? this.isLoading,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      hasUpdated: hasUpdated ?? this.hasUpdated,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
