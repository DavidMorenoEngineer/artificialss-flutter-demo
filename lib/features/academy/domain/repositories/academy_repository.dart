import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/academy_content.dart';

abstract interface class AcademyRepository {
  Future<Either<Failure, AcademyContent>> fetch();
}
