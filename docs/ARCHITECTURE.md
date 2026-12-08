# Architecture d'AFRI BUSINESS AI

## 1. Vue d'ensemble
L'application suit une architecture **Feature-First** combinée à la **Clean Architecture** côté Flutter, adossée à **Supabase** (PostgreSQL, Auth, Storage, Edge Functions).

## 2. Arborescence cible du projet Flutter
```text
lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── router/
│   │   └── app_router.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   └── l10n/
│       ├── app_strings_fr.dart
│       └── app_strings_en.dart
├── core/
│   ├── config/
│   │   └── env_config.dart
│   ├── errors/
│   │   └── failure.dart
│   ├── network/
│   │   └── supabase_client_provider.dart
│   ├── utils/
│   │   └── currency_formatter.dart
│   └── widgets/
│       └── main_scaffold.dart
└── features/
    ├── auth/
    │   ├── domain/
    │   ├── data/
    │   └── presentation/
    ├── company/
    │   ├── domain/
    │   ├── data/
    │   └── presentation/
    ├── customers/
    ├── suppliers/
    ├── products/
    ├── inventory/
    ├── sales_expenses/
    ├── finances/
    ├── quotes_invoices/
    ├── carpentry/
    ├── ai_assistant/
    ├── business_plans/
    ├── ads_monetization/
    ├── stats/
    ├── notifications/
    └── subscriptions/
