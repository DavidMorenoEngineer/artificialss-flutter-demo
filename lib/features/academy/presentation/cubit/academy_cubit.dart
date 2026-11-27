import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/state/loadable.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/academy_content.dart';
import '../../domain/usecases/get_academy.dart';

@injectable
class AcademyCubit extends Cubit<Loadable<AcademyContent>> {
  AcademyCubit(this._getAcademy) : super(const Loadable.loading());

  final GetAcademy _getAcademy;

  Future<void> load() async {
    emit(const Loadable.loading());
    final result = await _getAcademy(const NoParams());
    emit(result.fold((failure) => Loadable<AcademyContent>.failure(failure), (data) => Loadable<AcademyContent>.success(data)));
  }
}
