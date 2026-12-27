import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _messagePreview = true;
  bool _readReceipts = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Card(
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: const CircleAvatar(
              radius: 28,
              child: Icon(Icons.person_outline, size: 30),
            ),
            title: const Text(
              'Votre compte MinaGram',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text('Profil, numéro et nom d’utilisateur'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 12),
        _sectionTitle('COMPTE'),
        const Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.person_outline),
                title: Text('Mon profil'),
                subtitle: Text('Nom, photo et @username'),
                trailing: Icon(Icons.chevron_right),
              ),
              Divider(height: 1, indent: 56),
              ListTile(
                leading: Icon(Icons.phone_android),
                title: Text('Numéro de téléphone'),
                trailing: Icon(Icons.chevron_right),
              ),
              Divider(height: 1, indent: 56),
              ListTile(
                leading: Icon(Icons.email_outlined),
                title: Text('Adresse e-mail'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        _sectionTitle('PRÉFÉRENCES'),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.notifications_outlined),
                title: const Text('Notifications'),
                value: _notifications,
                onChanged: (value) =>
                    setState(() => _notifications = value),
              ),
              const Divider(height: 1, indent: 56),
              SwitchListTile(
                secondary: const Icon(Icons.visibility_outlined),
                title: const Text('Aperçu des messages'),
                value: _messagePreview,
                onChanged: (value) =>
                    setState(() => _messagePreview = value),
              ),
            ],
          ),
        ),
        _sectionTitle('CONFIDENTIALITÉ ET SÉCURITÉ'),
        Card(
          child: Column(
            children: [
              const ListTile(
                leading: Icon(Icons.lock_outline),
                title: Text('Chiffrement et sécurité'),
                trailing: Icon(Icons.chevron_right),
              ),
              const Divider(height: 1, indent: 56),
              SwitchListTile(
                secondary: const Icon(Icons.done_all),
                title: const Text('Confirmations de lecture'),
                value: _readReceipts,
                onChanged: (value) => setState(() => _readReceipts = value),
              ),
              const Divider(height: 1, indent: 56),
              const ListTile(
                leading: Icon(Icons.block_outlined),
                title: Text('Contacts bloqués'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        _sectionTitle('APPLICATION'),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.palette_outlined),
                title: const Text('Apparence'),
                subtitle: Text(isDark ? 'Mode sombre' : 'Mode clair'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
              const Divider(height: 1, indent: 56),
              const ListTile(
                leading: Icon(Icons.language),
                title: Text('Langue'),
                subtitle: Text('Français'),
                trailing: Icon(Icons.chevron_right),
              ),
              const Divider(height: 1, indent: 56),
              const ListTile(
                leading: Icon(Icons.storage_outlined),
                title: Text('Stockage et données'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        _sectionTitle('À PROPOS'),
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('MinaGram'),
            subtitle: Text('Connectés, partout. · Version 0.1.0'),
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.fromLTRB(8, 18, 8, 8),
        child: Text(
          title,
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
      );
}
