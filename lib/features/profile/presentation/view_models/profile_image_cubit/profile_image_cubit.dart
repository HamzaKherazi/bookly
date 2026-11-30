import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'profile_image_state.dart';

class ProfileImageCubit extends Cubit<ProfileImageState> {
  ProfileImageCubit() : super(ProfileImageInitial());

  void setProfileImage(String imagePath) {
    emit(ProfileImageSelected(imagePath));
  }

  void removeProfileImage() {
    emit(ProfileImageRemoved());
  }

  void reset() {
    emit(ProfileImageInitial());
  }
}
