import 'package:flutter/material.dart';

class ModalSheetApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isDismissible: true,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 16),
            //Пункты меню
            bottomItem(context, icon: Icons.group_add, text: 'Новая группа'),
            bottomItem(context, icon: Icons.lock, text: 'Секретный чат'),
            bottomItem(context, icon: Icons.person_add, text: 'Новый участник'),
            bottomItem(context, icon: Icons.playlist_add_outlined, text: 'Добавка'),

          ],
        );
      },
    );
  }

  Widget bottomItem(
    BuildContext context, {
    required IconData icon,
    required String text,
  }) {
    return ListTile(
      leading: Icon(icon, size: 24),
      title: Text(text, style: TextStyle(fontSize: 16)),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$text выбрано'),
            duration: Duration(seconds: 3),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Пример ModalBottomSheet'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showBottomSheet(context),
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Text('Главный экран', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
