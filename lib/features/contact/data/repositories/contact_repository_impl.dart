import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/contact_request.dart';
import '../../domain/repositories/contact_repository.dart';
import '../datasources/contact_data_source.dart';

@LazySingleton(as: ContactRepository)
class ContactRepositoryImpl implements ContactRepository {
  const ContactRepositoryImpl(this._dataSource);

  final ContactDataSource _dataSource;

  @override
  Future<Either<Failure, String>> submit(ContactRequest request) =>
      TaskEither.tryCatch(() => _dataSource.submit(request), (error, _) => Failure.unexpected(error.toString())).run();
}
