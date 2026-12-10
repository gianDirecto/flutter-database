import 'package:assignment9/helpers/dbhelpers.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class Myscreen extends StatefulWidget {
  Myscreen({super.key});

  @override
  State<Myscreen> createState() => _MyscreenState();
}

class _MyscreenState extends State<Myscreen> {
  List<Map<String, dynamic>> itemList = [];

  TextEditingController itemController = TextEditingController();

  // void addItem() {
  //   if (itemController.text.isEmpty) {
  //     return;
  //   }
  //   setState(() {
  //     itemList.add(itemController.text);
  //     itemController.clear();
  //   });
  //   print('executed');
  // }

  Future<void> addItem() async {
    if (itemController.text.isEmpty) return;

    await Dbhelpers.insertItem(itemController.text);
    itemController.clear();
    await loadItems();
  }

  // void deleteAll() {
  //   setState(() {
  //     itemList.clear();
  //   });
  // }

  Future<void> deleteAll() async {
    await Dbhelpers.deleteAllItems();
    await loadItems();
  }

  Future<void> loadItems() async {
    final items = await Dbhelpers.getItems();
    setState(() {
      itemList = items;
    });
  }

  @override
  void initState() {
    super.initState();
    loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Quiz"),
        actions: [IconButton(onPressed: deleteAll, icon: Icon(Icons.delete))],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            TextField(controller: itemController),
            ElevatedButton(onPressed: addItem, child: Text("Add Item")),
            Expanded(
              child: ListView.builder(
                itemCount: itemList.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(itemList[index][Dbhelpers.colItemName]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
