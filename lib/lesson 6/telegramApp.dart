import 'package:flutter/material.dart';

class TelegramApp extends StatefulWidget {
  @override
  State<TelegramApp> createState() => TelegramAppState();
}

class TelegramAppState extends State<TelegramApp> {
  ThemeMode themeMode = ThemeMode.light;
  void toggleTheme() {
    setState(() {
      themeMode = themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(backgroundColor: Colors.blueAccent),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.blueAccent,
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color(0xFF0E1621),
        primaryColor: Color(0xFF3390EC),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFF17212B)),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF263238),
        ),
      ),

      home: HomePage(onToggleTheme: toggleTheme, themeMode: themeMode),
    );
  }
}

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  final List<Widget> pages = [ChatsPage(), CallPage(), ContactPage()];

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0
              ? 'Telegram'
              : selectedIndex == 1
              ? 'Звонки'
              : 'Контакты',
        ),
        centerTitle: selectedIndex != 0,
        leading: selectedIndex == 0 ? null : null,
      ),
      floatingActionButton: selectedIndex == 0
          ? FloatingActionButton(
              onPressed: widget.onToggleTheme,
              child: Icon(
                widget.themeMode == ThemeMode.light
                    ? Icons.dark_mode
                    : Icons.light_mode,
              ),
            )
          : null,

      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Чаты'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Звонки'),
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts),
            label: 'Контакты',
          ),
        ],
      ),

      drawer: DrawerApp(
        themeMode: widget.themeMode,
        onToggleTheme: widget.onToggleTheme,
        onChangePage: changePage,
      ),
    );
  }
}

class DrawerApp extends StatelessWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final Function(int) onChangePage;

  const DrawerApp({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
    required this.onChangePage,
  });

  @override
  Widget build(BuildContext context) {
    final telegramBlue = Color(0xFF2AABEE);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.all(8),
        children: [
          Container(
            height: 170,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: telegramBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 35, color: Color(0xFF2AABEE)),
                ),
                SizedBox(height: 16),

                Text(
                  'Arsen Buronbaev',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '+996 777 77 77 77',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          drawerItem(
            context,
            icon: Icons.chat,
            title: 'Чаты',
            onTap: () {
              onChangePage(0);
              Navigator.pop(context);
            },
          ),
          drawerItem(
            context,
            icon: Icons.call,
            title: 'Звонки',
            onTap: () {
              onChangePage(1);
              Navigator.pop(context);
            },
          ),

          drawerItem(
            context,
            icon: Icons.person_2,
            title: 'Контакты',
            onTap: () {
              onChangePage(2);
              Navigator.pop(context);
            },
          ),

          Divider(),

          drawerItem(
            context,
            icon: Icons.settings,
            title: 'Настройки',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsPage()),
              );
            },
          ),

          SwitchListTile(
            secondary: Icon(Icons.dark_mode),
            title: Text('Ночная тема'),
            value: themeMode == ThemeMode.dark,
            onChanged: (value) {
              onToggleTheme();
            },
          ),

          drawerItem(
            context,
            icon: Icons.help,
            title: 'Служба поддержки',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 12,
    );
  }
}

class CallPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: Text('Звонки')),

      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Александр'),
            subtitle: Text('Входящий вызов'),
            trailing: Icon(Icons.call, color: Colors.grey),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Дмитрий'),
            subtitle: Text('Исходящий вызов'),
            trailing: Icon(Icons.call, color: Colors.green),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Папа'),
            subtitle: Text('Входящий вызов'),
            trailing: Icon(Icons.call, color: Colors.grey),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Мама'),
            subtitle: Text('Пропущенный вызов'),
            trailing: Icon(Icons.call, color: Colors.red),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Медер агай'),
            subtitle: Text('Пропущенный вызов'),
            trailing: Icon(Icons.call, color: Colors.red),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Кент'),
            subtitle: Text('Исходящий вызов'),
            trailing: Icon(Icons.call, color: Colors.green),
          ),
        ],
      ),
    );
  }
}

class ContactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: Text('Контакты')),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Александр'),
            subtitle: Text('онлайн'),
            trailing: Icon(Icons.more_vert),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Дмитрий'),
            subtitle: Text('был(-а) недавно'),
            trailing: Icon(Icons.more_vert),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Кент'),
            subtitle: Text('был(-а) 20 минут назад'),
            trailing: Icon(Icons.more_vert),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Мама'),
            subtitle: Text('был(-а) сегодня'),
            trailing: Icon(Icons.more_vert),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Папа'),
            subtitle: Text('был(-а) 12.11'),
            trailing: Icon(Icons.more_vert),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Медер агай'),
            subtitle: Text('онлайн'),
            trailing: Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Настройки')),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Мой профиль'),
            subtitle: Text('Изменить имя и фото'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Уведомления'),
            subtitle: Text('Звуки и оповещения'),
          ),
          ListTile(
            leading: Icon(Icons.lock),
            title: Text('Конфиденциальность'),
          ),
          ListTile(leading: Icon(Icons.chat), title: Text('Настройки чатов')),
          ListTile(
            leading: Icon(Icons.storage),
            title: Text('Данные и память'),
          ),
        ],
      ),
    );
  }
}

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.orange,
            child: Text('D', style: TextStyle(color: Colors.white)),
          ),
          title: Text('Дмитрий'),
          subtitle: Text('Ты сделал домашнее задание?'),
          trailing: Text('17:45'),
        ),
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.green,
            child: Text('M', style: TextStyle(color: Colors.white)),
          ),
          title: Text('Максим'),
          subtitle: Text('Увидимся завтра!'),
          trailing: Text('16:20'),
        ),
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.teal,
            child: Text('F', style: TextStyle(color: Colors.white)),
          ),
          title: Text('Flutter Group'),
          subtitle: Text('Новое задание'),
          trailing: Text('21.30'),
        ),
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.redAccent,
            child: Text('M', style: TextStyle(color: Colors.white)),
          ),
          title: Text('Мама'),
          subtitle: Text('Поел?'),
          trailing: Text('13.11'),
        ),
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.indigoAccent,
            child: Text('F', style: TextStyle(color: Colors.white)),
          ),
          title: Text('Папа'),
          subtitle: Text('Эшикке чык, батыраак'),
          trailing: Text('только что'),
        ),
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.orange,
            child: Text('M', style: TextStyle(color: Colors.white)),
          ),
          title: Text('Медер агай'),
          subtitle: Text('Урок переносится на завтра!!'),
          trailing: Text('11.35'),
        ),
      ],
    );
  }
}
