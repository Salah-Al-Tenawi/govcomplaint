class UserModel {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String repassword;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.repassword,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json[''],
      lastName: json[''],
      email: json[''],
      password: json[''],
      repassword: json[''],
    );
  }
}
