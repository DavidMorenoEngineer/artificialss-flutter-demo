import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/product.dart';
import '../repositories/portfolio_repository.dart';

@injectable
class GetPortfolio implements UseCase<List<Product>, NoParams> {
  const GetPortfolio(this._repository);

  final PortfolioRepository _repository;

  @override
  Future<Either<Failure, List<Product>>> call(NoParams params) => _repository.fetch();
}
