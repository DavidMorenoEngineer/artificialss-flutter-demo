import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/entities/lab_event.dart';
import '../../domain/repositories/lab_repository.dart';
import '../datasources/lab_data_source.dart';

@LazySingleton(as: LabRepository)
class LabRepositoryImpl implements LabRepository {
  const LabRepositoryImpl(this._dataSource);

  final LabDataSource _dataSource;

  @override
  Stream<Either<Failure, LabEvent>> reply(List<ChatMessage> history) async* {
    try {
      await for (final event in _dataSource.reply(history)) {
        yield right(event);
      }
    } catch (error) {
      yield left(Failure.unexpected(error.toString()));
    }
  }
}
