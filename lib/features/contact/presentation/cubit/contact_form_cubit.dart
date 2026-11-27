import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/contact_request.dart';
import '../../domain/usecases/submit_contact_request.dart';

part 'contact_form_cubit.freezed.dart';

enum ContactStatus { editing, submitting, success, failure }

@freezed
abstract class ContactFormState with _$ContactFormState {
  const factory ContactFormState({
    @Default(ContactRequest()) ContactRequest request,
    @Default(<ContactField, String>{}) Map<ContactField, String> errors,
    @Default(false) bool showErrors,
    @Default(ContactStatus.editing) ContactStatus status,
    String? reference,
  }) = _ContactFormState;
}

/// Holds the proposal form, validates it, and runs the (mock) submission.
@injectable
class ContactFormCubit extends Cubit<ContactFormState> {
  ContactFormCubit(this._submit) : super(const ContactFormState());

  final SubmitContactRequest _submit;

  void edit(ContactRequest Function(ContactRequest r) change) {
    final request = change(state.request);
    emit(state.copyWith(request: request, errors: request.validate(), status: ContactStatus.editing));
  }

  void toggleService(String service) => edit((r) {
    final s = {...r.services};
    if (!s.remove(service)) s.add(service);
    return r.copyWith(services: s);
  });

  Future<void> submit() async {
    if (state.status == ContactStatus.submitting) return;
    final errors = state.request.validate();
    if (errors.isNotEmpty) {
      emit(state.copyWith(errors: errors, showErrors: true));
      return;
    }
    emit(state.copyWith(status: ContactStatus.submitting, errors: const {}));
    final result = await _submit(state.request);
    emit(
      result.fold(
        (_) => state.copyWith(status: ContactStatus.failure),
        (ref) => state.copyWith(status: ContactStatus.success, reference: ref),
      ),
    );
  }

  void reset() => emit(const ContactFormState());
}
