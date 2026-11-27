import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/chat_message.dart';
import '../entities/lab_event.dart';

abstract interface class LabRepository {
  /// Streams the lab assistant's reply to the last user message in [history].
  Stream<Either<Failure, LabEvent>> reply(List<ChatMessage> history);
}
