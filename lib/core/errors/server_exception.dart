import 'package:app_madarin_3081_staff/common/enums/server_exception_type.dart';

class ServerException implements Exception {
  final String err;
  final ServerExceptionType type;

  ServerException({required this.err, this.type = ServerExceptionType.api});

  @override
  String toString() => err;
}
