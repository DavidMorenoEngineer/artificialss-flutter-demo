import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/legal_content.dart';
import '../repositories/legal_repository.dart';

@injectable
class GetLegal implements UseCase<LegalContent, NoParams> {
  const GetLegal(this._repository);

  final LegalRepository _repository;

  @override
  Future<Either<Failure, LegalContent>> call(NoParams params) => _repository.fetch();
}
