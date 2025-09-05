class Auth {
  final String? id;
  final String? username;
  final String? password;
  final String? email;
  final String? token;
  final int? statusCode;
  final String? message;
  final String? status;

  Auth({
    this.id,
    this.username,
    this.password,
    required this.email,
    this.token,
    this.statusCode,
    this.message,
    this.status,
  });
}
