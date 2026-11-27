import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/state/loadable.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/software_content.dart';
import '../../domain/usecases/get_software.dart';

@injectable
class SoftwareCubit extends Cubit<Loadable<SoftwareContent>> {
  SoftwareCubit(this._getSoftware) : super(const Loadable.loading());

  final GetSoftware _getSoftware;

  Future<void> load() async {
    emit(const Loadable.loading());
    final result = await _getSoftware(const NoParams());
    emit(result.fold((failure) => Loadable<SoftwareContent>.failure(failure), (data) => Loadable<SoftwareContent>.success(data)));
  }
}
