import 'package:bloc/bloc.dart';
import 'package:bookly/features/profile/data/models/profile_info_model.dart';
import 'package:bookly/features/profile/data/repos/profile_info_repo.dart';
import 'package:meta/meta.dart';

part 'profile_info_state.dart';

class ProfileInfoCubit extends Cubit<ProfileInfoState> {
  ProfileInfoCubit(this.profileInfoRepo) : super(ProfileInfoState());

  final ProfileInfoRepo profileInfoRepo;

  Future<void> getProfileInfo() async {
    if (state.hasLoaded || state.isLoading) return;
    emit(state.copyWith(clearError: true, isLoading: true, hasUpdated: false));

    try {
      final result = await profileInfoRepo.getProfileInfo();
      result.fold(
        (failure) => emit(
          state.copyWith(isLoading: false, errorMessage: failure.errMessage),
        ),
        (profileInfo) => emit(
          state.copyWith(
            isLoading: false,
            hasLoaded: true,
            profileInfo: profileInfo,
          ),
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> updateProfileInfo({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String? imageUrl,
  }) async {
    emit(state.copyWith(clearError: true, isLoading: true, hasUpdated: false));
    try {
      final result = await profileInfoRepo.updateProfileInfo(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone: phone,
        imagePath: imageUrl,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(isLoading: false, errorMessage: failure.toString()),
        ),
        (_) => emit(
          state.copyWith(
            profileInfo: ProfileInfoModel(
              firstName: firstName,
              lastName: lastName,
              email: email,
              phone: phone,
              imagePath: imageUrl,
            ),
            isLoading: false,
            hasUpdated: true,
          ),
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
