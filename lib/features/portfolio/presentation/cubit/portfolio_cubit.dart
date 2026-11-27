import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/state/loadable.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_portfolio.dart';

@injectable
class PortfolioCubit extends Cubit<Loadable<List<Product>>> {
  PortfolioCubit(this._getPortfolio) : super(const Loadable.loading());

  final GetPortfolio _getPortfolio;

  Future<void> load() async {
    emit(const Loadable.loading());
    final result = await _getPortfolio(const NoParams());
    emit(result.fold((failure) => Loadable<List<Product>>.failure(failure), (data) => Loadable<List<Product>>.success(data)));
  }
}
