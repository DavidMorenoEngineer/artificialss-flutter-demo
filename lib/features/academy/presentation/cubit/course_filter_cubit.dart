import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'course_filter_cubit.freezed.dart';

@freezed
abstract class CourseFilterState with _$CourseFilterState {
  const factory CourseFilterState({@Default('All') String track, @Default('') String query}) = _CourseFilterState;
}

/// Track chips + search over the course catalog.
@injectable
class CourseFilterCubit extends Cubit<CourseFilterState> {
  CourseFilterCubit() : super(const CourseFilterState());

  void selectTrack(String track) => emit(state.copyWith(track: track));

  void search(String query) => emit(state.copyWith(query: query));
}
