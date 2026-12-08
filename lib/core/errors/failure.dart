/// Représente une erreur métier ou technique normalisée dans l'application.
class Failure {
  final String message;
  final String? code;

  const Failure({
    required this.message,
    this.code,
  });

  @override
  String toString() => code != null ? 'Failure($code): $message' : 'Failure: $message';
}
