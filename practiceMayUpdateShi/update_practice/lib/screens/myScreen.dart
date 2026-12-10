import 'package:flutter/material.dart';
import 'package:update_practice/screens/updateScreen.dart';

class Myscreen extends StatefulWidget {
  const new({super.key});

  @override
  State<Myscreen> createState() => _MyscreenState();
}

class _MyscreenState extends State<Myscreen> {
  var itemList = [];
  TextEditingController itemController = TextEditingController();

  void addItem() {
    if (itemController.text.isEmpty) {
      return;
    }

    setState(() {
      itemList.add(itemController.text);
      itemController.clear();
    });
  }

  void updateItem(int index) async {
    var newName = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) {
          return Updatescreen(itemName: itemList[index]);
        },
      ),
    );

    if (newName != null && newName.isNotEmpty) {
      setState(() {
        itemList[index] = newName;
      });
    }
  }

  void deleteItem(int index) {
    setState(() {
      itemList.removeAt(index);
    });
  }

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
                      title: Text(itemList[index]),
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
