class ProfileAvatarModel {
  final String? imagePath;
  final String firstName;
  final String lastName;
  final String email;

  ProfileAvatarModel({
    required this.imagePath,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  factory ProfileAvatarModel.fromJson(Map<String, dynamic> json) {
    return ProfileAvatarModel(
      imagePath: json['image_path'] as String?,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String,
    );
  }
}
