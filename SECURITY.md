# Politique de sécurité MinaGram

## Signaler une vulnérabilité

Ne publiez pas de détails exploitables dans une issue publique. Signalez toute vulnérabilité au mainteneur du dépôt par un canal privé et fournissez une description du problème, son impact, les étapes minimales pour le reproduire et les versions concernées. N'accédez pas aux données d'autrui, ne perturbez pas le service et ne divulguez pas publiquement la faille avant qu'un correctif soit disponible.

## Contrôles déjà activés

- GitHub Actions exécute Gitleaks pour détecter les secrets présents dans l'historique Git.
- Les permissions du workflow sont limitées ; seul le job Android dispose de l'écriture nécessaire pour publier une release.
- Les fichiers locaux de signature, certificats et configurations privées sont exclus de Git.

## Contrôles obligatoires avant mise en production

- Authentification : OTP téléphone, vérification de l'adresse e-mail, limitation des tentatives et récupération de compte sécurisée.
- Supabase : RLS activée sur toutes les tables exposées, politiques testées par rôle, privilèges minimaux, buckets privés et URL signées à durée courte.
- Secrets : secrets serveur uniquement dans le coffre de secrets ou les variables protégées du déploiement ; jamais dans l'application mobile.
- Messagerie : chiffrement de bout en bout reposant sur une bibliothèque et un protocole audités, gestion des clés et vérification des appareils.
- Appels : autorisation côté serveur, jetons éphémères et validation des participants.
- Fichiers : contrôle du type réel, de la taille et des droits d'accès ; noms de fichiers générés côté serveur.
- Protection applicative : validation des entrées, limitation de débit, journalisation sans contenu privé ni jetons.
- Livraison : dépendances verrouillées, tests automatisés, signature des versions et gestion sécurisée des certificats.

## Limites actuelles

MinaGram est encore un socle Flutter. Les fonctions serveur, Supabase, l'authentification, les conversations, les appels et le chiffrement de bout en bout ne sont pas encore présents. Les contrôles listés comme obligatoires ne peuvent pas être considérés comme actifs tant qu'ils n'ont pas été implémentés et testés.
