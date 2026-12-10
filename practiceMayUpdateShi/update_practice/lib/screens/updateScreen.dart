import 'package:flutter/material.dart';

class Updatescreen extends StatefulWidget {
  String? itemName;
  Updatescreen({this.itemName, super.key});

  @override
  State<Updatescreen> createState() => _UpdatescreenState();
}

class _UpdatescreenState extends State<Updatescreen> {
  TextEditingController itemController = TextEditingController();
  var itemList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    itemController = TextEditingController(text: widget.itemName);
  }

  void updateItem() {
    Navigator.pop(context, itemController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: .start,
          children: [
            Text("Edit Item Name"),
            TextField(controller: itemController),
            ElevatedButton(onPressed: updateItem, child: Text('Update')),
          ],
        ),
      ),
    );
  }
}
