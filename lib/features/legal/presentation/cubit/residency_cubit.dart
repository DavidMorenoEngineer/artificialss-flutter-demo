import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// The selected residency pathway (by name) in the "Residency Pathways" tabs.
@injectable
class ResidencyCubit extends Cubit<String> {
  ResidencyCubit() : super('Pensionado');

  void select(String pathway) => emit(pathway);
}
