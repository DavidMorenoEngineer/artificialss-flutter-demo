import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/product.dart';

abstract interface class PortfolioRepository {
  Future<Either<Failure, List<Product>>> fetch();
}
