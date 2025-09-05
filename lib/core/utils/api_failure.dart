abstract class Failure implements Exception {
  final String message;
  const Failure(this.message);
}

class ApiFailure extends Failure {
  final int? statusCode;
  const ApiFailure(super.message, {this.statusCode});

  @override
  String toString() => "ApiFailure($statusCode): $message";
}

class NetworkFailure extends Failure {
   NetworkFailure(super.message);
}
