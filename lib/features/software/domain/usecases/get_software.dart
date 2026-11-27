import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/software_content.dart';
import '../repositories/software_repository.dart';

@injectable
class GetSoftware implements UseCase<SoftwareContent, NoParams> {
  const GetSoftware(this._repository);

  final SoftwareRepository _repository;

  @override
  Future<Either<Failure, SoftwareContent>> call(NoParams params) => _repository.fetch();
}
