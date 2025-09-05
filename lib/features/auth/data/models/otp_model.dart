import 'package:project_skripsi/features/auth/domain/entities/otp.dart';

class OtpModel extends OtpEntity {
  OtpModel({super.email, super.code, required super.status, super.message});

  factory OtpModel.fromJson(Map<String, dynamic> json) {
    return OtpModel(status: json["status"], message: json["data"]?["message"]);
  }

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "code": code,
    };
  }
}
