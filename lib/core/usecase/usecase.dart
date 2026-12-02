import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import '../error/failures.dart';

/// One business action. Each use case is a class with a single [call].
///
/// [T] is the success value; [Params] is the input (use [NoParams] when
/// there is none).
abstract interface class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

/// Input for use cases that need none.
final class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
