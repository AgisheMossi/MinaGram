import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

class IosSettingsScreen extends StatefulWidget {
  const IosSettingsScreen({super.key});

  @override
  State<IosSettingsScreen> createState() => _IosSettingsScreenState();
}

class _IosSettingsScreenState extends State<IosSettingsScreen> {
  bool _messagePreviews = true;
  bool _sounds = true;
  bool _readReceipts = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 31,
                backgroundColor: Color(0xFFEDE7FF),
                child: Icon(
                  CupertinoIcons.person_fill,
                  size: 30,
                  color: Color(0xFF6D28D9),
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Votre compte MinaGram',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Configurer votre profil',
                      style: TextStyle(
                        color: CupertinoColors.secondaryLabel,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const CupertinoListTileChevron(),
            ],
          ),
        ),
        CupertinoListSection.insetGrouped(
          header: const Text('COMPTE'),
          children: [
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.person_crop_circle),
              title: const Text('Profil'),
              subtitle: const Text('Photo, nom et nom d’utilisateur'),
              trailing: const CupertinoListTileChevron(),
              onTap: () {},
            ),
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.phone),
              title: const Text('Numéro de téléphone'),
              trailing: const CupertinoListTileChevron(),
              onTap: () {},
            ),
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.mail),
              title: const Text('Adresse e-mail'),
              trailing: const CupertinoListTileChevron(),
              onTap: () {},
            ),
          ],
        ),
        CupertinoListSection.insetGrouped(
          header: const Text('NOTIFICATIONS'),
          children: [
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.bell),
              title: const Text('Aperçus des messages'),
              trailing: CupertinoSwitch(
                value: _messagePreviews,
                onChanged: (value) =>
                    setState(() => _messagePreviews = value),
              ),
            ),
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.speaker_2),
              title: const Text('Sons'),
              trailing: CupertinoSwitch(
                value: _sounds,
                onChanged: (value) => setState(() => _sounds = value),
              ),
            ),
          ],
        ),
        CupertinoListSection.insetGrouped(
          header: const Text('CONFIDENTIALITÉ'),
          children: [
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.lock_shield),
              title: const Text('Chiffrement et sécurité'),
              trailing: const CupertinoListTileChevron(),
              onTap: () {},
            ),
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.checkmark_seal),
              title: const Text('Confirmations de lecture'),
              trailing: CupertinoSwitch(
                value: _readReceipts,
                onChanged: (value) => setState(() => _readReceipts = value),
              ),
            ),
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.hand_raised),
              title: const Text('Contacts bloqués'),
              trailing: const CupertinoListTileChevron(),
              onTap: () {},
            ),
          ],
        ),
        CupertinoListSection.insetGrouped(
          header: const Text('APPLICATION'),
          children: [
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.moon_stars),
              title: const Text('Apparence'),
              subtitle: const Text('Selon les réglages de l’iPhone'),
              trailing: const CupertinoListTileChevron(),
              onTap: () {},
            ),
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.globe),
              title: const Text('Langue'),
              subtitle: const Text('Français'),
              trailing: const CupertinoListTileChevron(),
              onTap: () {},
            ),
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.archivebox),
              title: const Text('Stockage et données'),
              trailing: const CupertinoListTileChevron(),
              onTap: () {},
            ),
          ],
        ),
        CupertinoListSection.insetGrouped(
          header: const Text('À PROPOS'),
          children: const [
            CupertinoListTile(
              leading: Icon(CupertinoIcons.info),
              title: Text('MinaGram'),
              additionalInfo: Text('0.1.0'),
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 28, top: 4),
          child: Center(
            child: Text(
              'Connectés, partout.',
              style: TextStyle(
                color: CupertinoColors.secondaryLabel,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
