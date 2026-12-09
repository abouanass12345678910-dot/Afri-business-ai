/// Validation des entrées d'authentification (français et anglais).
class AuthValidators {
  AuthValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  static String? validateFullName(String? value, {required bool isEnglish}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return isEnglish ? 'Full name is required.' : 'Le nom complet est obligatoire.';
    }
    if (trimmed.length < 2) {
      return isEnglish
          ? 'Enter at least 2 characters.'
          : 'Saisissez au moins 2 caractères.';
    }
    if (trimmed.length > 80) {
      return isEnglish
          ? 'Full name is too long (max 80).'
          : 'Le nom est trop long (80 caractères max).';
    }
    return null;
  }

  static String? validateEmail(String? value, {required bool isEnglish}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return isEnglish ? 'Email is required.' : 'L’adresse e-mail est obligatoire.';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return isEnglish
          ? 'Enter a valid email address.'
          : 'Saisissez une adresse e-mail valide.';
    }
    return null;
  }

  static String? validatePassword(String? value, {required bool isEnglish}) {
    final pwd = value ?? '';
    if (pwd.isEmpty) {
      return isEnglish ? 'Password is required.' : 'Le mot de passe est obligatoire.';
    }
    if (pwd.length < 8) {
      return isEnglish
          ? 'Password must be at least 8 characters.'
          : 'Le mot de passe doit contenir au moins 8 caractères.';
    }
    final hasLetter = RegExp(r'[A-Za-z]').hasMatch(pwd);
    final hasDigit = RegExp(r'[0-9]').hasMatch(pwd);
    if (!hasLetter || !hasDigit) {
      return isEnglish
          ? 'Use at least one letter and one number.'
          : 'Utilisez au moins une lettre et un chiffre.';
    }
    return null;
  }
}
