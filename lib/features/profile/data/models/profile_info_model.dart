class ProfileInfoModel {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String? imagePath;

  const ProfileInfoModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.imagePath,
  });

  factory ProfileInfoModel.fromJson(Map<String, dynamic> json) {
    return ProfileInfoModel(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      imagePath: json['image_path'],
    );
  }
}
