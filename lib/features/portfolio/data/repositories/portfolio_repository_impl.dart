import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../datasources/portfolio_data_source.dart';

@LazySingleton(as: PortfolioRepository)
class PortfolioRepositoryImpl implements PortfolioRepository {
  const PortfolioRepositoryImpl(this._dataSource);

  final PortfolioDataSource _dataSource;

  @override
  Future<Either<Failure, List<Product>>> fetch() =>
      TaskEither.tryCatch(_dataSource.fetch, (error, _) => Failure.unexpected(error.toString())).run();
}
