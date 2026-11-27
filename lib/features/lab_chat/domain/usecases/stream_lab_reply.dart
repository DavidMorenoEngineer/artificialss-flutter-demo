import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../entities/chat_message.dart';
import '../entities/lab_event.dart';
import '../repositories/lab_repository.dart';

@injectable
class StreamLabReply {
  const StreamLabReply(this._repository);

  final LabRepository _repository;

  Stream<Either<Failure, LabEvent>> call(List<ChatMessage> history) => _repository.reply(history);
}
