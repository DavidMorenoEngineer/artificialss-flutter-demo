import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/software_content.dart';
import '../../domain/repositories/software_repository.dart';
import '../datasources/software_data_source.dart';

@LazySingleton(as: SoftwareRepository)
class SoftwareRepositoryImpl implements SoftwareRepository {
  const SoftwareRepositoryImpl(this._dataSource);

  final SoftwareDataSource _dataSource;

  @override
  Future<Either<Failure, SoftwareContent>> fetch() =>
      TaskEither.tryCatch(_dataSource.fetch, (error, _) => Failure.unexpected(error.toString())).run();
}
