import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/state/loadable.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/legal_content.dart';
import '../../domain/usecases/get_legal.dart';

@injectable
class LegalCubit extends Cubit<Loadable<LegalContent>> {
  LegalCubit(this._getLegal) : super(const Loadable.loading());

  final GetLegal _getLegal;

  Future<void> load() async {
    emit(const Loadable.loading());
    final result = await _getLegal(const NoParams());
    emit(result.fold((failure) => Loadable<LegalContent>.failure(failure), (data) => Loadable<LegalContent>.success(data)));
  }
}
