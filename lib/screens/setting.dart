import 'package:flutter/material.dart';
import 'package:greenppojjag/colors.dart';

const List<Widget> notificationWay = <Widget>[
  Text('소리'),
  Text('진동'),
  Text('무음'),
];

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDark = false;
  bool _isNotice = true;
  final List<bool> _selectedNotificationWays = <bool>[true, false, false];

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDark ? ThemeData.dark() : ThemeData.light(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => {Navigator.pop(context)},
            icon: Icon(Icons.arrow_back_outlined),
            color: greenColor1,
          ),
          centerTitle: true,
          title: Text(
            "설정",
            style: TextStyle(color: greenColor1, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            child: ListView(
              children: [
                _SingleSection(
                  title: "기본 설정",
                  children: [
                    _CustomListTile(
                      title: "다크 모드",
                      icon: Icons.dark_mode_outlined,
                      trailing: Switch(
                        activeThumbColor: greenColor1,
                        value: _isDark,
                        onChanged: (value) {
                          setState(() {
                            _isDark = value;
                          });
                        },
                      ),
                    ),
                    _CustomListTile(title: "언어", icon: Icons.language_outlined),
                  ],
                ),
                const Divider(),
                _SingleSection(
                  title: "알림",
                  children: [
                    _CustomListTile(
                      title: "메시지 알림",
                      icon: Icons.notifications_none_rounded,
                      trailing: Switch(
                        activeThumbColor: greenColor1,
                        value: _isNotice,
                        onChanged: (value) {
                          setState(() {
                            _isNotice = value;
                          });
                        },
                      ),
                    ),
                    _CustomListTile(
                      title: "알림 방식",
                      icon: Icons.music_note_outlined,
                      trailing: ToggleButtons(
                        isSelected: _selectedNotificationWays,
                        onPressed: (int index) {
                          setState(() {
                            // The button that is tapped is set to true, and the others to false.
                            for (
                              int i = 0;
                              i < _selectedNotificationWays.length;
                              i++
                            ) {
                              _selectedNotificationWays[i] = i == index;
                            }
                          });
                        },
                        borderRadius: const BorderRadius.all(
                          Radius.circular(8),
                        ),
                        selectedBorderColor: greenColor1,
                        selectedColor: Colors.white,
                        fillColor: greenColor2,
                        color: greenColor2,
                        constraints: const BoxConstraints(
                          minHeight: 30.0,
                          minWidth: 70.0,
                        ),
                        children: notificationWay,
                      ),
                    ),
                    const _CustomListTile(
                      title: "물주기 알림 주기",
                      icon: Icons.timer_outlined,
                    ),
                  ],
                ),
                const Divider(),
                const _SingleSection(
                  title: "계정 및 백업",
                  children: [
                    _CustomListTile(
                      title: "프로필 정보",
                      icon: Icons.person_outline_outlined,
                    ),
                    _CustomListTile(
                      title: "문의하기",
                      icon: Icons.help_outline_rounded,
                    ),
                    _CustomListTile(
                      title: "소프트웨어 정보",
                      icon: Icons.info_outline_rounded,
                    ),
                    _CustomListTile(
                      title: "로그아웃",
                      icon: Icons.exit_to_app_rounded,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomListTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget? trailing;
  const _CustomListTile({
    required this.title,
    required this.icon,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      leading: Icon(icon),
      trailing: trailing,
      onTap: () {},
    );
  }
}

class _SingleSection extends StatelessWidget {
  final String? title;
  final List<Widget> children;
  const _SingleSection({this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title!,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: greenColor1,
              ),
            ),
          ),
        Column(children: children),
      ],
    );
  }
}
