import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/network/supabase_client_provider.dart';
import '../../data/repositories/supabase_auth_repository.dart';
import '../../domain/entities/auth_user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

/// Fournisseur du repository d'authentification.
final Provider<AuthRepository> authRepositoryProvider =
    Provider<AuthRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return SupabaseAuthRepository(client);
});

/// État courant de l'authentification (utilisateur connecté ou null).
class AuthController extends StateNotifier<AuthUserEntity?> {
  final AuthRepository _repository;

  AuthController(this._repository) : super(_repository.currentUser) {
    _repository.authStateChanges().listen((user) {
      state = user;
    });
  }

  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _repository.signIn(email: email, password: password);
      state = user;
      return null;
    } on Failure catch (f) {
      return f.message;
    }
  }

  Future<String?> signUp({
    required String fullName,
    required String email,
    required String password,
    String preferredLanguage = 'fr',
  }) async {
    try {
      final user = await _repository.signUp(
        fullName: fullName,
        email: email,
        password: password,
        preferredLanguage: preferredLanguage,
      );
      state = user;
      return null;
    } on Failure catch (f) {
      return f.message;
    }
  }

  Future<void> signOut() async {
    await _repository.signOut();
    state = null;
  }
}

final StateNotifierProvider<AuthController, AuthUserEntity?>
    authControllerProvider =
    StateNotifierProvider<AuthController, AuthUserEntity?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthController(repo);
});
