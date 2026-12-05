
enum  Gender { male("male"), female("female"), other("other");

  final String value;

  const Gender(this.value);

  @override
  String toString() => value;
}


class User{
  int id;
  String username;
  String email;
  String firstName;
  String lastName;
  Gender? gender;
  String? imageUrl;
  String refreshToken;
  String accessToken;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.gender,
    this.imageUrl,
    required this.refreshToken,
    required this.accessToken,
  });


factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      gender: Gender.values.asNameMap()[json['gender']],
      imageUrl: json['image'],
      refreshToken: json['refreshToken'],
      accessToken: json['accessToken']
    );
  }

}