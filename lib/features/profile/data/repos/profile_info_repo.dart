import 'package:bookly/core/failures/errors.dart';
import 'package:bookly/features/profile/data/models/profile_avatar_model.dart';
import 'package:bookly/features/profile/data/models/profile_info_model.dart';
import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileInfoRepo {
  final SupabaseClient supabase;

  ProfileInfoRepo(this.supabase);

  Future<Either<Failure, ProfileInfoModel>> getProfileInfo() async {
    try {
      final user = supabase.auth.currentUser;

      if (user == null) {
        return Left(SupabaseFailure('User not authenticated'));
      }

      final response = await supabase
          .from('users')
          .select()
          .eq('user_id', user.id)
          .single();

      final profileInfo = ProfileInfoModel.fromJson({
        ...response,
        'email': user.email ?? '',
      });

      return Right(profileInfo);
    } catch (e) {
      return Left(SupabaseFailure(e.toString()));
    }
  }

  Future<Either<Failure, void>> updateProfileInfo({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String? imagePath,
  }) async {
    try {
      // 1. Update first and last name
      final user = supabase.auth.currentUser;

      await supabase
          .from('users')
          .update({
            'first_name': firstName,
            'last_name': lastName,
            'phone': phone,
            'image_path': imagePath,
          })
          .eq('user_id', user!.id);

      // 2. Update email only if it has changed
      final currentEmail = supabase.auth.currentUser?.email;

      if (currentEmail != email) {
        await supabase.auth.updateUser(UserAttributes(email: email));
      }

      print('email updated to: ${user.email}');

      return const Right(null);
    } catch (e) {
      return Left(SupabaseFailure(e.toString()));
    }
  }

  Future<Either<Failure, ProfileAvatarModel>> getProfileAvatarInfo() async {
    try {
      final user = supabase.auth.currentUser;

      final response = await supabase
          .from('users')
          .select('first_name, last_name, image_path')
          .eq('user_id', user!.id)
          .single();

      final profileAvatarInfo = ProfileAvatarModel.fromJson({
        ...response,
        'email': user.email ?? '',
      });

      print('Profile Avatar Info: ${profileAvatarInfo.firstName} ${profileAvatarInfo.lastName}, Email: ${profileAvatarInfo.email}, Image Path: ${profileAvatarInfo.imagePath}');

      return Right(profileAvatarInfo);
    } catch (e) {
      return Left(SupabaseFailure(e.toString()));
    }
  }
}
