import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/contact_request.dart';

abstract interface class ContactRepository {
  /// Sends the request and returns its reference code.
  Future<Either<Failure, String>> submit(ContactRequest request);
}
