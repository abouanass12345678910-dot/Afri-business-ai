import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/auth_user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

/// Implémentation Supabase Auth avec repli local sécurisé si Supabase
/// n'est pas encore configuré via `--dart-define`.
class SupabaseAuthRepository implements AuthRepository {
  final SupabaseClient? _client;
  final StreamController<AuthUserEntity?> _localController =
      StreamController<AuthUserEntity?>.broadcast();
  AuthUserEntity? _localUser;

  SupabaseAuthRepository(this._client);

  AuthUserEntity? _mapSupabaseUser(User? user) {
    if (user == null) return null;
    final metaName = user.userMetadata?['full_name']?.toString().trim();
    return AuthUserEntity(
      id: user.id,
      email: user.email ?? '',
      fullName: (metaName != null && metaName.isNotEmpty)
          ? metaName
          : (user.email ?? 'Utilisateur'),
      isDemoMode: false,
    );
  }

  @override
  AuthUserEntity? get currentUser {
    if (_client != null) {
      return _mapSupabaseUser(_client.auth.currentUser);
    }
    return _localUser;
  }

  @override
  Stream<AuthUserEntity?> authStateChanges() {
    if (_client != null) {
      return _client.auth.onAuthStateChange
          .map((event) => _mapSupabaseUser(event.session?.user));
    }
    return _localController.stream;
  }

  @override
  Future<AuthUserEntity> signIn({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (_client == null) {
      final demoUser = AuthUserEntity(
        id: 'demo-user-local',
        email: cleanEmail,
        fullName: cleanEmail.split('@').first,
        isDemoMode: true,
      );
      _localUser = demoUser;
      _localController.add(demoUser);
      return demoUser;
    }

    try {
      final response = await _client.auth.signInWithPassword(
        email: cleanEmail,
        password: password,
      );
      final mapped = _mapSupabaseUser(response.user);
      if (mapped == null) {
        throw const Failure(message: 'Session utilisateur introuvable.');
      }
      return mapped;
    } on AuthException catch (e) {
      throw Failure(message: e.message, code: e.statusCode);
    } catch (_) {
      throw const Failure(message: 'Erreur de connexion au serveur.');
    }
  }

  @override
  Future<AuthUserEntity> signUp({
    required String fullName,
    required String email,
    required String password,
    String preferredLanguage = 'fr',
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final cleanName = fullName.trim();

    if (_client == null) {
      final demoUser = AuthUserEntity(
        id: 'demo-user-local',
        email: cleanEmail,
        fullName: cleanName,
        isDemoMode: true,
      );
      _localUser = demoUser;
      _localController.add(demoUser);
      return demoUser;
    }

    try {
      final response = await _client.auth.signUp(
        email: cleanEmail,
        password: password,
        data: {
          'full_name': cleanName,
          'preferred_language': preferredLanguage,
        },
      );
      final mapped = _mapSupabaseUser(response.user);
      if (mapped == null) {
        throw const Failure(
          message: 'Compte créé. Vérifiez votre e-mail si la confirmation est activée.',
        );
      }
      return mapped;
    } on AuthException catch (e) {
      throw Failure(message: e.message, code: e.statusCode);
    } catch (e) {
      if (e is Failure) rethrow;
      throw const Failure(message: 'Erreur lors de la création du compte.');
    }
  }

  @override
  Future<void> signOut() async {
    if (_client != null) {
      await _client.auth.signOut();
      return;
    }
    _localUser = null;
    _localController.add(null);
  }
}
