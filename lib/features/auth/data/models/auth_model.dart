class AuthModel {
  final String? id;
  final String? username;
  final String? password;
  final String? email;
  final String? token;
  final int? statusCode;
  final String? message;
  final String? status;

  AuthModel({
    this.id,
    this.username,
    this.password,
    this.email,
    this.token,
    this.statusCode,
    this.message,
    this.status,
  });

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      id: json['user']?['id'],
      username: json['user']?['username'],
      password: json['user']?['password'],
      email: json['user']?['email'],
      token: json['data']?['token'],
      statusCode: json['statusCode'],
      message: json['message'],
      status: json['status'],
    );
  }
}
