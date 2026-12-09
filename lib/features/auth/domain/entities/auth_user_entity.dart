/// Représente l'utilisateur authentifié dans la couche domaine.
class AuthUserEntity {
  final String id;
  final String email;
  final String fullName;
  final bool isDemoMode;

  const AuthUserEntity({
    required this.id,
    required this.email,
    required this.fullName,
    this.isDemoMode = false,
  });
}
