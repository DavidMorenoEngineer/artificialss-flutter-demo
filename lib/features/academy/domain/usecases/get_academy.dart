import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/academy_content.dart';
import '../repositories/academy_repository.dart';

@injectable
class GetAcademy implements UseCase<AcademyContent, NoParams> {
  const GetAcademy(this._repository);

  final AcademyRepository _repository;

  @override
  Future<Either<Failure, AcademyContent>> call(NoParams params) => _repository.fetch();
}
