import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/academy_content.dart';
import '../../domain/repositories/academy_repository.dart';
import '../datasources/academy_data_source.dart';

@LazySingleton(as: AcademyRepository)
class AcademyRepositoryImpl implements AcademyRepository {
  const AcademyRepositoryImpl(this._dataSource);

  final AcademyDataSource _dataSource;

  @override
  Future<Either<Failure, AcademyContent>> fetch() =>
      TaskEither.tryCatch(_dataSource.fetch, (error, _) => Failure.unexpected(error.toString())).run();
}
