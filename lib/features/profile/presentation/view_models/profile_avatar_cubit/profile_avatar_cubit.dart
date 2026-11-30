import 'package:bloc/bloc.dart';
import 'package:bookly/features/profile/data/models/profile_avatar_model.dart';
import 'package:bookly/features/profile/data/repos/profile_info_repo.dart';
import 'package:meta/meta.dart';

part 'profile_avatar_state.dart';

class ProfileAvatarCubit extends Cubit<ProfileAvatarState> {
  ProfileAvatarCubit(this.profileInfoRepo) : super(ProfileAvatarInitial());
  final ProfileInfoRepo profileInfoRepo;

  Future<void> getProfileAvatarInfo() async {
    emit(ProfileAvatarLoading());
    try {
      var result = await profileInfoRepo.getProfileAvatarInfo();
      result.fold(
        (failure) => emit(ProfileAvatarError(failure.errMessage)),
        (profileAvatarModel) => emit(ProfileAvatarSuccess(profileAvatarModel)),
      );
    } catch (e) {
      emit(ProfileAvatarError(e.toString()));
    }
  }
}
