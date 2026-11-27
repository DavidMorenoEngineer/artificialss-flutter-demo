import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/contact_request.dart';
import '../repositories/contact_repository.dart';

/// Validates, then submits. An invalid request never reaches the repository.
@injectable
class SubmitContactRequest implements UseCase<String, ContactRequest> {
  const SubmitContactRequest(this._repository);

  final ContactRepository _repository;

  @override
  Future<Either<Failure, String>> call(ContactRequest params) async {
    if (params.validate().isNotEmpty) return left(const Failure.unexpected('invalid request'));
    return _repository.submit(params);
  }
}
