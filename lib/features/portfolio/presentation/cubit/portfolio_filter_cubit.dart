import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product.dart';

part 'portfolio_filter_cubit.freezed.dart';

/// `status == null` means "All".
@freezed
abstract class PortfolioFilterState with _$PortfolioFilterState {
  const factory PortfolioFilterState({ProductStatus? status}) = _PortfolioFilterState;
}

@injectable
class PortfolioFilterCubit extends Cubit<PortfolioFilterState> {
  PortfolioFilterCubit() : super(const PortfolioFilterState());

  void select(ProductStatus? status) => emit(PortfolioFilterState(status: status));
}
