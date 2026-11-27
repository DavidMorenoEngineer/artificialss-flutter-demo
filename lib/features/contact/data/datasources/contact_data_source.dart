import 'package:injectable/injectable.dart';

import '../../domain/entities/contact_request.dart';

/// Seam for the proposal inbox. The default is an offline mock — nothing
/// leaves the device; a real client (REST, email relay) would implement this.
abstract interface class ContactDataSource {
  Future<String> submit(ContactRequest request);
}

@LazySingleton(as: ContactDataSource)
class ContactMockDataSource implements ContactDataSource {
  ContactMockDataSource();

  /// Simulated round-trip so the UI's submitting state is visible.
  Duration latency = const Duration(milliseconds: 700);

  @override
  Future<String> submit(ContactRequest request) async {
    await Future<void>.delayed(latency);
    // Deterministic reference: same request, same code.
    final hash = Object.hash(request.email.trim().toLowerCase(), request.project.trim(), request.description.trim().length);
    return 'AX-${(hash.abs() % 9000 + 1000)}';
  }
}
