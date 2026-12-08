/// Textes de base d'AFRI BUSINESS AI : Français d'abord, Anglais ensuite.
class AppStrings {
  final String languageCode;

  const AppStrings({required this.languageCode});

  bool get isEnglish => languageCode == 'en';

  String get appName => 'AFRI BUSINESS AI';

  String get navDashboard => isEnglish ? 'Dashboard' : 'Tableau de bord';
  String get navActivity => isEnglish ? 'Activity' : 'Activité';
  String get navCarpentry => isEnglish ? 'Carpentry' : 'Menuiserie';
  String get navAi => isEnglish ? 'AI Assistant' : 'Assistant IA';
  String get navAccount => isEnglish ? 'Account' : 'Compte';

  String get settingsTitle => isEnglish ? 'Appearance & Language' : 'Apparence et langue';
  String get themeLabel => isEnglish ? 'Theme mode' : 'Mode du thème';
  String get themeSystem => isEnglish ? 'System' : 'Système';
  String get themeLight => isEnglish ? 'Light' : 'Clair';
  String get themeDark => isEnglish ? 'Dark' : 'Sombre';

  String get languageLabel => isEnglish ? 'Language' : 'Langue';
  String get langFrench => isEnglish ? 'French (Default)' : 'Français (Défaut)';
  String get langEnglish => isEnglish ? 'English' : 'Anglais';

  String get phase3Banner => isEnglish
      ? 'Phase 3: Design system & GoRouter navigation active'
      : 'Phase 3 : Design system et navigation GoRouter actifs';

  String get sampleProPlan => isEnglish
      ? 'Pro Plan example: 2,000 FCFA/month'
      : 'Exemple forfait Pro : 2 000 FCFA/mois';

  String sectionPlaceholder(String sectionName) {
    return isEnglish
        ? '$sectionName module will be built in upcoming phases.'
        : 'Le module « $sectionName » sera développé dans les phases suivantes.';
  }
}
