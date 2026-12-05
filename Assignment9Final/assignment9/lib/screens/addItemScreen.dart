import 'package:assignment9/helpers/dbhelper.dart';
import 'package:flutter/material.dart';

class Additemscreen extends StatefulWidget {
  Additemscreen({super.key, this.product});

  final Map<String, dynamic>? product;

  @override
  State<Additemscreen> createState() => _AdditemscreenState();
}

class _AdditemscreenState extends State<Additemscreen> {
  final skuController = TextEditingController();
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final discountedPriceController = TextEditingController();
  final quantityController = TextEditingController();
  final manufacturerController = TextEditingController();

  bool get isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();

    final product = widget.product;
    if (product != null) {
      skuController.text = product[Dbhelpers.colSku] ?? '';
      nameController.text = product[Dbhelpers.colName] ?? '';
      descriptionController.text = product[Dbhelpers.colDesc] ?? '';
      priceController.text = product[Dbhelpers.colPrice].toString();
      discountedPriceController.text = product[Dbhelpers.colDiscPrice]
          .toString();
      quantityController.text = product[Dbhelpers.colQty].toString();
      manufacturerController.text = product[Dbhelpers.colManufacturer] ?? '';
    }
  }

  void showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> saveProduct() async {
    if (skuController.text.isEmpty ||
        nameController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        priceController.text.isEmpty ||
        discountedPriceController.text.isEmpty ||
        quantityController.text.isEmpty ||
        manufacturerController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    final price = double.tryParse(priceController.text);
    final discountedPrice = double.tryParse(discountedPriceController.text);
    final quantity = int.tryParse(quantityController.text);

    if (price == null) {
      showError('Price must be a number');
      return;
    }
    if (discountedPrice == null) {
      showError('Discounted Price must be a number');
      return;
    }
    if (quantity == null) {
      showError('Quantity must be a whole number');
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'Update' : 'Add'),
        content: Text(
          isEditing
              ? 'You are about to update ${nameController.text}.\nAre you sure?'
              : 'You are about to add ${nameController.text}.\nAre you sure?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Yes', style: TextStyle(color: Colors.pink)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('No', style: TextStyle(color: Colors.purple)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    Map<String, dynamic> product = {
      Dbhelpers.colSku: skuController.text,
      Dbhelpers.colName: nameController.text,
      Dbhelpers.colDesc: descriptionController.text,
      Dbhelpers.colPrice: price,
      Dbhelpers.colDiscPrice: discountedPrice,
      Dbhelpers.colQty: quantity,
      Dbhelpers.colManufacturer: manufacturerController.text,
    };

    if (isEditing) {
      await Dbhelpers.updateProduct(widget.product![Dbhelpers.colId], product);
    } else {
      await Dbhelpers.insertProduct(product);
    }

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          isEditing ? 'Edit Product' : 'Add Product',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView(
        padding: .all(8),
        children: [
          ListTile(
            title: Text('SKU'),
            subtitle: TextField(controller: skuController),
          ),
          ListTile(
            title: Text('Name'),
            subtitle: TextField(controller: nameController),
          ),
          ListTile(
            title: Text('Description'),
            subtitle: TextField(controller: descriptionController),
          ),
          ListTile(
            title: Text('Price'),
            subtitle: TextField(controller: priceController),
          ),
          ListTile(
            title: Text('Discounted Price'),
            subtitle: TextField(controller: discountedPriceController),
          ),
          ListTile(
            title: Text('Quantity'),
            subtitle: TextField(controller: quantityController),
          ),
          ListTile(
            title: Text('Manufacturer'),
            subtitle: TextField(controller: manufacturerController),
          ),
          SizedBox(height: 16),
          Padding(
            padding: .all(20),
            child: ElevatedButton(
              onPressed: saveProduct,
              child: Text(isEditing ? 'Update Product' : 'Add Product'),
            ),
          ),
        ],
      ),
    );
  }
}
