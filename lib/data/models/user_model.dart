
enum  Gender { male, female, other }


class User{
  int id;
  String username;
  String firstName;
  String lastName;
  Gender? gender;
  String? imageUrl;

  User({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    this.gender,
    this.imageUrl,
  });


factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      gender: Gender.values.asNameMap()[json['gender']],
      imageUrl: json['image_url'],
    );
  }

//  Map<String, dynamic> toJson() => {
//     'id': id,
//     'username': username,
//     'first_name': firstName,
//     'last_name': lastName,
//     'gender': gender?.name,
//     'image_url': imageUrl,
//   };

}