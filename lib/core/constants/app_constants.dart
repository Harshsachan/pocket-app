/// App-wide behaviour settings that aren't visual (those live in the DLS).
abstract final class AppConstants {
  /// How long to wait after the last keystroke before searching.
  static const Duration searchDebounce = Duration(milliseconds: 300);
}
