import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/software_content.dart';

abstract interface class SoftwareRepository {
  Future<Either<Failure, SoftwareContent>> fetch();
}
