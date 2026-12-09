import '../entities/auth_user_entity.dart';

/// Contrat d'authentification indépendant de l'infrastructure.
abstract class AuthRepository {
  AuthUserEntity? get currentUser;

  Stream<AuthUserEntity?> authStateChanges();

  Future<AuthUserEntity> signIn({
    required String email,
    required String password,
  });

  Future<AuthUserEntity> signUp({
    required String fullName,
    required String email,
    required String password,
    String preferredLanguage = 'fr',
  });

  Future<void> signOut();
}
