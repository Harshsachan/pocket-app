import 'package:fpdart/fpdart.dart';

import 'exceptions.dart';
import 'failures.dart';

/// Runs a repository's data-source call and converts the outcome into an
/// [Either]: the value on success, or the matching [Failure] on error.
///
/// ```dart
/// Future<Either<Failure, List<Product>>> getProducts() =>
///     guardRepositoryCall(() async => (await _remote.getProducts()).toEntities());
/// ```
///
/// A `TypeError` or `FormatException` (e.g. from a model's `fromJson`
/// meeting unexpected JSON) becomes a [ParsingFailure].
Future<Either<Failure, T>> guardRepositoryCall<T>(
  Future<T> Function() call,
) async {
  try {
    return Right(await call());
  } on AppException catch (exception) {
    return Left(_toFailure(exception));
  } on FormatException {
    return const Left(ParsingFailure());
  } catch (error) {
    return Left(
      error is TypeError ? const ParsingFailure() : const UnexpectedFailure(),
    );
  }
}

Failure _toFailure(AppException exception) {
  return switch (exception) {
    NetworkException() => const NetworkFailure(),
    ServerException(:final statusCode) => ServerFailure(statusCode: statusCode),
    ParsingException() => const ParsingFailure(),
  };
}
