base class ApiException implements Exception {
  final String? message;

  const ApiException({this.message});

  @override
  String toString() => "$runtimeType(message: $message)";
}

base class TimeoutException extends ApiException {
  const TimeoutException({super.message});
}

base class InternetConnectionException extends ApiException {
  const InternetConnectionException({super.message});
}

base class TokenExpiredException extends ApiException {
  const TokenExpiredException({super.message});
}

base class UnauthorizedException extends ApiException {
  const UnauthorizedException({super.message});
}

base class ApiResponseException extends ApiException {
  final int statusCode;
  final Map<String, dynamic>? error;

  const ApiResponseException({
    required this.statusCode,
    super.message,
    this.error,
  });

  factory ApiResponseException.fromJson(Map<String, dynamic> json) {
    print(
        "${json}ApiResponseExceptionApiResponseExceptionApiResponseExceptionApiResponseExceptionApiResponseExceptionApiResponseExceptionApiResponseExceptionApiResponseException");
    return ApiResponseException(
      statusCode: json['status_code'] as int,
      message: json['message'] as String?,
      error: json['error'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status_code': statusCode,
      'message': message,
      'error': error,
    };
  }

  @override
  String toString() =>
      "$runtimeType(statusCode: $statusCode, message: $message, error: $error)";

  ApiResponseException copyWith({
    int? statusCode,
    String? message,
    Map<String, dynamic>? error,
  }) {
    return ApiResponseException(
      statusCode: statusCode ?? this.statusCode,
      message: message ?? this.message,
      error: error ?? this.error,
    );
  }
}
