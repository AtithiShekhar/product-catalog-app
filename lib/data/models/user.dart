import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String email;
  final String token;

  const User({
    required this.email,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'] as String,
      token: json['token'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'token': token,
    };
  }

  @override
  List<Object?> get props => [email, token];
}
