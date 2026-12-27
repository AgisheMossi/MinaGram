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

Le chiffrement de bout en bout sera fondé sur un protocole et une bibliothèque cryptographiques éprouvés et audités. Aucun algorithme maison ne sera utilisé. Ne jamais committer de clés privées, mots de passe ou secrets.
