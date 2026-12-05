import 'package:assignment9/helpers/dbhelper.dart';
import 'package:assignment9/screens/addItemScreen.dart';
import 'package:flutter/material.dart';

class Myscreen extends StatefulWidget {
  Myscreen({super.key});

  @override
  State<Myscreen> createState() => _MyscreenState();
}

class _MyscreenState extends State<Myscreen> {
  List<Map<String, dynamic>> productList = [];

  Future<void> loadProducts() async {
    final products = await Dbhelpers.getProducts();
    setState(() {
      productList = products;
    });
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> openProductScreen({Map<String, dynamic>? product}) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => Additemscreen(product: product)),
    );

    if (saved == true) {
      await loadProducts();
    }
  }

  Future<void> deleteProduct(Map<String, dynamic> product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete'),
        content: Text(
          'You are about to delete ${product[Dbhelpers.colName]}.\nAre you sure?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Yes', style: TextStyle(color: Colors.pink)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('No', style: TextStyle(color: Colors.purple)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await Dbhelpers.deleteProduct(product[Dbhelpers.colId]);
    await loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          'Product Management',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () => openProductScreen(),
            icon: Icon(Icons.add_circle, color: Colors.white),
          ),
        ],
      ),
      body: productList.isEmpty
          ? Center(child: Text('No products yet. Tap + to add one.'))
          : ListView.builder(
              itemCount: productList.length,
              itemBuilder: (context, index) {
                final product = productList[index];
                final price = product[Dbhelpers.colPrice] as num;

                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('lib/assets/image/mouse.png'),
                  ),
                  title: Text(product[Dbhelpers.colName]),
                  subtitle: Text('Php ${price.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => openProductScreen(product: product),
                        icon: Icon(Icons.edit, color: Colors.amber),
                      ),
                      IconButton(
                        onPressed: () => deleteProduct(product),
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
