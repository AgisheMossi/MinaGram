# MinaGram

**Connectés, partout.**

MinaGram est une application de messagerie instantanée multiplateforme construite avec Flutter pour Android et iOS.

## Première étape

Cette initialisation comprend le socle Flutter, les thèmes clair/sombre et la navigation principale. Les services d'authentification, de messagerie, de stockage, les appels et le chiffrement de bout en bout seront intégrés progressivement et testés séparément.

## Identité visuelle

- Violet : `#8B5CF6`
- Lavande : `#C4B5FD`
- Violet profond : `#6D28D9`
- Thèmes clair et sombre.

## Démarrage

Installer Flutter, puis exécuter :

```bash
flutter doctor
flutter pub get
flutter create . --platforms=android,ios
flutter run
```

La commande `flutter create` génère les dossiers natifs Android et iOS avec le SDK installé.

## Sécurité

Le dépôt intègre une première barrière de sécurité dans GitHub Actions : analyse de l'historique Git à la recherche de secrets exposés avec Gitleaks. Les permissions des workflows sont limitées au strict nécessaire : seul le job Android peut publier une release.

Règles : ne jamais committer de mots de passe, clés privées, certificats, jetons ou fichiers de signature. Conserver `pubspec.lock` dans Git pour rendre les dépendances reproductibles. Les politiques RLS devront protéger chaque table et chaque bucket Supabase. Le chiffrement de bout en bout devra utiliser une implémentation reconnue et auditée, jamais un algorithme maison.

**État actuel :** l'authentification, Supabase, les règles RLS, le stockage privé et le chiffrement des conversations ne sont pas encore implémentés. Ne pas utiliser l'application pour échanger des données sensibles avant leur mise en place et leur audit.

Voir [SECURITY.md](SECURITY.md) pour la politique de sécurité et la feuille de route.
