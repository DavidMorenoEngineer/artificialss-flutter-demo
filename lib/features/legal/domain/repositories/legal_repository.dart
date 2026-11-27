import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/legal_content.dart';

abstract interface class LegalRepository {
  Future<Either<Failure, LegalContent>> fetch();
}
