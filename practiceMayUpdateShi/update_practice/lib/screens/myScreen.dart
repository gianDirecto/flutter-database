import 'package:flutter/material.dart';
import 'package:update_practice/helpers/dbHelper.dart';
import 'package:update_practice/screens/updateScreen.dart';

class Myscreen extends StatefulWidget {
  const new({super.key});

  @override
  State<Myscreen> createState() => _MyscreenState();
}

class _MyscreenState extends State<Myscreen> {
  // var itemList = [];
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
  // }

  Future<void> addItem() async {
    if (itemController.text.isEmpty) {
      return;
    }

    await Dbhelper.insertItem(itemController.text);
    await loaditems();
  }

  Future<void> loaditems() async {
    var itemsss = await Dbhelper.getItems();
    setState(() {
      itemList = itemsss;
    });
  }

  Future<void> deleteItem(int index) async {
    var itemuuu = itemList[index];
    await Dbhelper.deleteItem(itemuuu[Dbhelper.colId]);
    await loaditems();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loaditems();
  }

  // void updateItem(int index) async {
  //   var newName = await Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (_) {
  //         return Updatescreen(itemName: itemList[index]);
  //       },
  //     ),
  //   );

  //   if (newName != null && newName.isNotEmpty) {
  //     setState(() {
  //       itemList[index] = newName;
  //     });
  //   }
  // }

  void updateItem(int index) async {
    var item = itemList[index];

    var newName = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) {
          return Updatescreen(itemName: item[Dbhelper.colName]);
        },
      ),
    );

    if (newName != null && newName.isNotEmpty) {
      await Dbhelper.updateItem(item[Dbhelper.colId], newName);
      await loaditems();
    }
  }

  // void deleteItem(int index) {
  //   setState(() {
  //     itemList.removeAt(index);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              TextField(controller: itemController),
              ElevatedButton(onPressed: addItem, child: Text('Add Item')),
              Expanded(
                child: ListView.builder(
                  itemCount: itemList.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(itemList[index][Dbhelper.colName]),
                      trailing: Row(
                        mainAxisSize: .min,
                        children: [
                          IconButton(
                            onPressed: () {
                              updateItem(index);
                            },
                            icon: Icon(Icons.edit),
                          ),
                          IconButton(
                            onPressed: () {
                              deleteItem(index);
                            },
                            icon: Icon(Icons.delete),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
