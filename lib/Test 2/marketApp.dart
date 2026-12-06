import 'package:flutter/material.dart';

void main() {
  runApp(MarketApp());
}

class MarketApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CatalogListPage(),
    );
  }
}

class CatalogListPage extends StatelessWidget {
  final List<Map<String, String>> products = List.generate(
    10,
    (i) => {'title': 'Item ${i + 1}', 'desc': 'Описание элемента ${i + 1}'},
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Каталог'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];

          return Card(
            child: ListTile(
              leading: Icon(Icons.shopping_bag, color: Colors.blue, size: 35),
              title: Text(item['title']!),
              subtitle: Text(item['desc']!),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(
                      title: item['title']!,
                      desc: item['desc']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ProductDetailPage extends StatefulWidget {
  final String title;
  final String desc;

  ProductDetailPage({required this.title, required this.desc});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.indigo),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.shopping_bag, size: 100, color: Colors.blue),

            SizedBox(height: 20),

            Text(widget.title, style: TextStyle(fontSize: 24)),

            SizedBox(height: 12),

            Text(widget.desc),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    isFavorite ? Colors.green : Colors.deepPurple,
                  ),
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                ),
                onPressed: () {
                  setState(() {
                    isFavorite = !isFavorite;
                  });
                },
                child: Text(
                  isFavorite ? 'Добавлено в избранное' : 'Добавить в избранное',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
