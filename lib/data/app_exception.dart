class AppException implements Exception {
  final _message; //message : the actual error detail
  final _prefix; //prefix: the short label of the type error

  AppException([this._message, this._prefix]);

  @override
  String toString() {
    return "$_prefix $_message";
  }
}

class FetchDataException extends AppException {
  FetchDataException([String? message])
    : super(message, "Error During Communication");
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message, "Invalid Request");
}

class UnauthorizedException extends AppException {
  UnauthorizedException([String? message])
    : super(message, "Unauthorized Request");
}

class UnvalidException extends AppException {
  UnvalidException([String? message]) : super(message, "Invalid Input");
}
