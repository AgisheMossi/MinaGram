import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../calls/calls_screen.dart';
import '../chats/chats_screen.dart';
import '../groups/groups_screen.dart';
import '../settings/ios_settings_screen.dart';
import '../statuses/statuses_screen.dart';

class IosHomeShell extends StatelessWidget {
  const IosHomeShell({super.key});

  static const _titles = <String>[
    'MinaGram',
    'Groupes',
    'Statuts',
    'Appels',
    'Réglages',
  ];

  static const List<Widget> _screens = <Widget>[
    ChatsScreen(),
    GroupsScreen(),
    StatusesScreen(),
    CallsScreen(),
    IosSettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return CupertinoTheme(
      data: CupertinoThemeData(
        brightness: brightness,
        primaryColor: AppColors.violet,
        barBackgroundColor: brightness == Brightness.dark
            ? CupertinoColors.black
            : CupertinoColors.systemBackground,
      ),
      child: CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          activeColor: AppColors.violet,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.chat_bubble_2),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person_2),
              label: 'Groupes',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.circle),
              label: 'Statuts',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.phone),
              label: 'Appels',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.settings),
              label: 'Réglages',
            ),
          ],
        ),
        tabBuilder: (context, index) {
          return CupertinoTabView(
            builder: (context) => CupertinoPageScaffold(
              navigationBar: CupertinoNavigationBar(
                middle: Text(
                  _titles[index],
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                trailing: index == 4
                    ? null
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CupertinoButton(
                            padding: const EdgeInsets.symmetric(horizontal: 7),
                            minimumSize: Size.zero,
                            onPressed: () {},
                            child: const Icon(CupertinoIcons.search),
                          ),
                          if (index == 0)
                            CupertinoButton(
                              padding: const EdgeInsets.only(left: 7),
                              minimumSize: Size.zero,
                              onPressed: () {},
                              child: const Icon(CupertinoIcons.square_pencil),
                            ),
                        ],
                      ),
              ),
              child: SafeArea(
                top: false,
                child: _screens[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
