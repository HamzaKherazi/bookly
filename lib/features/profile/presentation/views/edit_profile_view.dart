import 'package:bookly/constants.dart';
import 'package:bookly/core/utils/service_locator.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:bookly/features/profile/data/repos/profile_info_repo.dart';
import 'package:bookly/features/profile/presentation/view_models/profile_image_cubit/profile_image_cubit.dart';
import 'package:bookly/features/profile/presentation/view_models/profile_info_cubit/profile_info_cubit.dart';
import 'package:bookly/features/profile/presentation/views/widgets/edit_profile_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: kPrimaryColor,
        backgroundColor: kBackgroundColor,
        title: Text('Edit Profile', style: Styles.textStyle22),
        centerTitle: true,
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                ProfileInfoCubit(getIt.get<ProfileInfoRepo>())
                  ..getProfileInfo(),
          ),
          BlocProvider(create: (context) => ProfileImageCubit()),
        ],
        child: EditProfileViewBody(),
      ),
    );
  }
}
