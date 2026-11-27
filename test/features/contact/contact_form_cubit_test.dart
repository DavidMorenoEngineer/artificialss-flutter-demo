import 'package:artificialss_flutter_demo/core/error/failure.dart';
import 'package:artificialss_flutter_demo/features/contact/domain/entities/contact_request.dart';
import 'package:artificialss_flutter_demo/features/contact/domain/repositories/contact_repository.dart';
import 'package:artificialss_flutter_demo/features/contact/domain/usecases/submit_contact_request.dart';
import 'package:artificialss_flutter_demo/features/contact/presentation/cubit/contact_form_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements ContactRepository {}

const _valid = ContactRequest(
  name: 'Ana Mora',
  email: 'ana@example.com',
  website: 'example.com',
  description: 'A bilingual booking app for a small hotel in Turrialba.',
  services: {'MVP Development & Prototyping'},
);

void main() {
  setUpAll(() => registerFallbackValue(const ContactRequest()));

  test('an empty request reports every required field', () {
    expect(
      const ContactRequest().validate().keys,
      containsAll([ContactField.name, ContactField.email, ContactField.description, ContactField.services]),
    );
  });

  test('rejects a malformed email and website, accepts a valid request', () {
    expect(_valid.copyWith(email: 'ana@').validate().keys, [ContactField.email]);
    expect(_valid.copyWith(website: 'not a site').validate().keys, [ContactField.website]);
    expect(_valid.validate(), isEmpty);
  });

  test('submitting an invalid form shows errors and never calls the repository', () async {
    final repo = _MockRepository();
    final cubit = ContactFormCubit(SubmitContactRequest(repo));
    await cubit.submit();
    expect(cubit.state.showErrors, isTrue);
    expect(cubit.state.status, ContactStatus.editing);
    verifyNever(() => repo.submit(any()));
  });

  test('a valid form goes submitting -> success with a reference', () async {
    final repo = _MockRepository();
    when(() => repo.submit(any())).thenAnswer((_) async => right('AX-1234'));
    final cubit = ContactFormCubit(SubmitContactRequest(repo));
    cubit.edit((_) => _valid);
    final states = <ContactStatus>[];
    final sub = cubit.stream.listen((s) => states.add(s.status));
    await cubit.submit();
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    expect(states, [ContactStatus.submitting, ContactStatus.success]);
    expect(cubit.state.reference, 'AX-1234');
  });

  test('a failing repository leaves the form editable with a failure status', () async {
    final repo = _MockRepository();
    when(() => repo.submit(any())).thenAnswer((_) async => left(const Failure.unexpected('offline')));
    final cubit = ContactFormCubit(SubmitContactRequest(repo))..edit((_) => _valid);
    await cubit.submit();
    expect(cubit.state.status, ContactStatus.failure);
  });
}
