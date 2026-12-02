import '../constants/app_strings.dart';
import 'failures.dart';

/// The user-facing message for each [Failure] type.
extension FailureMessage on Failure {
  String get message {
    return switch (this) {
      NetworkFailure() => AppStrings.errorNetwork,
      ServerFailure() => AppStrings.errorServer,
      ParsingFailure() || UnexpectedFailure() => AppStrings.errorGeneric,
    };
  }
}
