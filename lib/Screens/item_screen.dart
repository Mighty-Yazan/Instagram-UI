import 'package:flutter/material.dart';
import '../core/utils/database_helper.dart';

class ItemScreen extends StatefulWidget {
  const ItemScreen({super.key});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  final _databaseHelper = DatabaseHelper();
  List<Map<String, dynamic>> _items = [];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final items = await _databaseHelper.getItems();
    setState(() {
      _items = items;
    });
  }

  Future<void> _addItem() async {
    if (_nameController.text.isEmpty ||
        _barcodeController.text.isEmpty ||
        _priceController.text.isEmpty) {
      _showSnackBar("Please fill all fields.");
      return;
    }

    final price = double.tryParse(_priceController.text);
    if (price == null) {
      _showSnackBar("Price must be a number.");
      return;
    }

    await _databaseHelper.insertItem({
      'name': _nameController.text,
      'barcode': _barcodeController.text,
      'price': price,
    });

    _clearFields();
    _loadItems();
  }

  Future<void> _updateItem(int id) async {
    final price = double.tryParse(_priceController.text) ?? 0.0;
    await _databaseHelper.updateItem({
      'id': id,
      'name': _nameController.text,
      'barcode': _barcodeController.text,
      'price': price,
    });

    _clearFields();
    _loadItems();
  }

  Future<void> _deleteItem(int id) async {
    await _databaseHelper.deleteItem(id);
    _loadItems();
  }

  void _clearFields() {
    _nameController.clear();
    _barcodeController.clear();
    _priceController.clear();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _showEditDialog(Map<String, dynamic> item) {
    _nameController.text = item['name'];
    _barcodeController.text = item['barcode'];
    _priceController.text = item['price'].toString();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit Item"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: _barcodeController,
              decoration: InputDecoration(labelText: "Barcode"),
            ),
            TextField(
              controller: _priceController,
              decoration: InputDecoration(labelText: "Price"),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancel")),
          TextButton(
            onPressed: () {
              _updateItem(item['id']);
              Navigator.pop(context);
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Items")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _barcodeController,
              decoration: InputDecoration(labelText: "Barcode"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _priceController,
              decoration: InputDecoration(labelText: "Price"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: _addItem, child: Text("Add Item")),
            SizedBox(height: 20),
            Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return ListTile(
                    title: Text(item['name']),
                    subtitle: Text("Barcode: ${item['barcode']}\nPrice: ${item['price']}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () => _showEditDialog(item),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () => _deleteItem(item['id']),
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
    );
  }
}