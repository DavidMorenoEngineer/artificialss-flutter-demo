import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/software_content.dart';

part 'engagement_cubit.freezed.dart';

@freezed
abstract class EngagementState with _$EngagementState {
  const factory EngagementState({@Default(EngagementRegion.unitedStates) EngagementRegion region}) = _EngagementState;
}

/// United States ⇄ Costa Rica toggle on the engagement models.
@injectable
class EngagementCubit extends Cubit<EngagementState> {
  EngagementCubit() : super(const EngagementState());

  void select(EngagementRegion region) => emit(EngagementState(region: region));
}
