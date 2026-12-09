/// Textes d'AFRI BUSINESS AI : Français d'abord, Anglais ensuite.
class AppStrings {
  final String languageCode;

  const AppStrings({required this.languageCode});

  bool get isEnglish => languageCode == 'en';

  String get appName => 'AFRI BUSINESS AI';

  // Navigation
  String get navDashboard => isEnglish ? 'Dashboard' : 'Tableau de bord';
  String get navActivity => isEnglish ? 'Activity' : 'Activité';
  String get navCarpentry => isEnglish ? 'Carpentry' : 'Menuiserie';
  String get navAi => isEnglish ? 'AI Assistant' : 'Assistant IA';
  String get navAccount => isEnglish ? 'Account' : 'Compte';

  // Apparence & Langue
  String get settingsTitle => isEnglish ? 'Appearance & Language' : 'Apparence et langue';
  String get themeLabel => isEnglish ? 'Theme mode' : 'Mode du thème';
  String get themeSystem => isEnglish ? 'System' : 'Système';
  String get themeLight => isEnglish ? 'Light' : 'Clair';
  String get themeDark => isEnglish ? 'Dark' : 'Sombre';
  String get languageLabel => isEnglish ? 'Language' : 'Langue';
  String get langFrench => isEnglish ? 'French (Default)' : 'Français (Défaut)';
  String get langEnglish => isEnglish ? 'English' : 'Anglais';

  // Authentification (Phase 4)
  String get loginTitle => isEnglish ? 'Sign in' : 'Connexion';
  String get loginSubtitle => isEnglish
      ? 'Access your AFRI BUSINESS AI workspace.'
      : 'Accédez à votre espace professionnel AFRI BUSINESS AI.';
  String get registerTitle => isEnglish ? 'Create an account' : 'Créer un compte';
  String get registerSubtitle => isEnglish
      ? 'Start free at 0 FCFA and manage your business.'
      : 'Démarrez gratuitement à 0 FCFA et gérez votre activité.';
  String get fullNameLabel => isEnglish ? 'Full name' : 'Nom complet';
  String get emailLabel => isEnglish ? 'Email address' : 'Adresse e-mail';
  String get passwordLabel => isEnglish ? 'Password' : 'Mot de passe';
  String get loginButton => isEnglish ? 'Sign in' : 'Se connecter';
  String get registerButton => isEnglish ? 'Create account' : 'Créer mon compte';
  String get logoutButton => isEnglish ? 'Sign out' : 'Se déconnecter';
  String get noAccountPrompt => isEnglish
      ? 'No account yet? Create one'
      : 'Pas encore de compte ? Créer un compte';
  String get alreadyHaveAccountPrompt => isEnglish
      ? 'Already have an account? Sign in'
      : 'Déjà un compte ? Se connecter';
  String get demoAuthNotice => isEnglish
      ? 'Supabase keys not configured: local test session enabled.'
      : 'Clés Supabase non configurées : session de test locale activée.';

  String get phaseBanner => isEnglish
      ? 'Authenticated workspace ready (Phase 4)'
      : 'Espace authentifié prêt (Phase 4)';

  String sectionPlaceholder(String sectionName) {
    return isEnglish
        ? '$sectionName module will be built in upcoming phases.'
        : 'Le module « $sectionName » sera développé dans les phases suivantes.';
  }
}
