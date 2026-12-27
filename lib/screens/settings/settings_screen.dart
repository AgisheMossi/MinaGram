import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const ListTile(
          leading: CircleAvatar(child: Icon(Icons.person_outline)),
          title: Text('Mon profil'),
          subtitle: Text('Configurer votre nom, photo et nom d’utilisateur'),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.palette_outlined),
          title: const Text('Apparence'),
          subtitle: Text(isDark ? 'Mode sombre actif' : 'Mode clair actif'),
          trailing: const Icon(Icons.chevron_right),
        ),
        const ListTile(
          leading: Icon(Icons.lock_outline),
          title: Text('Confidentialité et sécurité'),
          subtitle: Text('Contrôles de confidentialité et appareils'),
        ),
        const ListTile(
          leading: Icon(Icons.notifications_outlined),
          title: Text('Notifications'),
        ),
        const ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('À propos de MinaGram'),
          subtitle: Text('Version 0.1.0 — Initialisation'),
        ),
      ],
    );
  }
}
