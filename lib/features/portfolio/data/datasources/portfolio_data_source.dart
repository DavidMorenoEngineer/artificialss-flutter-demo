import 'package:injectable/injectable.dart';

import '../../domain/entities/product.dart';
import 'portfolio_catalog.dart';

/// Static, deterministic content — no backend, matching the other showcase repos.
abstract interface class PortfolioDataSource {
  Future<List<Product>> fetch();
}

@LazySingleton(as: PortfolioDataSource)
class PortfolioMockDataSource implements PortfolioDataSource {
  const PortfolioMockDataSource();

  @override
  Future<List<Product>> fetch() async => PortfolioCatalog.products;
}
