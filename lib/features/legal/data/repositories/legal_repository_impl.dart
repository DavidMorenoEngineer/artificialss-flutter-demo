import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/legal_content.dart';
import '../../domain/repositories/legal_repository.dart';
import '../datasources/legal_data_source.dart';

@LazySingleton(as: LegalRepository)
class LegalRepositoryImpl implements LegalRepository {
  const LegalRepositoryImpl(this._dataSource);

  final LegalDataSource _dataSource;

  @override
  Future<Either<Failure, LegalContent>> fetch() =>
      TaskEither.tryCatch(_dataSource.fetch, (error, _) => Failure.unexpected(error.toString())).run();
}
