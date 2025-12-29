import 'package:project_skripsi/features/auth/domain/entities/auth.dart';

class AuthModel extends Auth {
  AuthModel({
    super.id,
    super.username,
    super.password,
    required super.email,
    super.token,
    super.statusCode,
    super.message,
    super.status,
    super.role,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      id: json['data']['user']?['id'],
      username: json['data']['user']?['username'],
      password: json['data']['user']?['password'],
      email: json['data']['user']?['email'],
      token: json['data']?['token'],
      role: json['data']['user']['role'],
      statusCode: json['statusCode'],
      message: json['message'],
      status: json['status'],
    );
  }
  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }

  factory AuthModel.fromJsonforResetPassword(Map<String, dynamic> json) {
    return AuthModel(
      id: json['data']?['id'],
      username: json['data']?['username'],
      password: json['data']?['password'],
      email: json['data']?['email'],
      role: json['data']['role'],
      status: json['status'],
    );
  }
}
