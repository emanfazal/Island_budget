import 'package:spender/util/exceptions/exception_messages_enum.dart';

class MessageException implements Exception {
  final ExceptionMessagesEnum messageEnum;

  MessageException({required this.messageEnum});
}

class SomethingWentWrongException extends MessageException {
  SomethingWentWrongException()
      : super(messageEnum: ExceptionMessagesEnum.somethingWentWrong);
}

class ImageNotSelectedException implements Exception {}

class ImageFileNotSupportedException implements Exception {}
