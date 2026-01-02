import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> items = [
    {"id": 1, "name": "Office Desk", "price": "1500 EGP"},
    {"id": 2, "name": "Meeting Table", "price": "Not for sale"},
    {"id": 3, "name": "Laptop Stand", "price": "\$45 USD"},
  ];

  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  void showForm(int? id) async {
    if (id != null) {
      final existingItem = items.firstWhere((element) => element['id'] == id);
      nameController.text = existingItem['name'];
      priceController.text = existingItem['price'];
    } else {
      nameController.clear();
      priceController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(
          id == null ? 'Add New Item' : 'Update Item',
          style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Item Name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.teal, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.inventory_2, color: Colors.teal),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                labelText: 'Price / Description',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.teal, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.description, color: Colors.teal),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              if (id == null) {
                _addItem();
              } else {
                _updateItem(id);
              }
              Navigator.of(context).pop();
            },
            child: Text(id == null ? 'Add' : 'Save'),
          )
        ],
      ),
    );
  }

  void _addItem() {
    setState(() {
      items.add({
        "id": DateTime.now().millisecondsSinceEpoch,
        "name": nameController.text,
        "price": priceController.text,
      });
    });
  }

  void _updateItem(int id) {
    setState(() {
      final index = items.indexWhere((element) => element['id'] == id);
      items[index]['name'] = nameController.text;
      items[index]['price'] = priceController.text;
    });
  }

  void _deleteItem(int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Item"),
        content: const Text("Are you sure you want to delete this?"),
        actions: [
          TextButton(
             onPressed: () => Navigator.of(ctx).pop(), 
             child: const Text("Cancel", style: TextStyle(color: Colors.black54))
          ),
          TextButton(
            onPressed: () {
              setState(() {
                items.removeWhere((element) => element['id'] == id);
              });
              Navigator.of(ctx).pop();
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory Manager'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 2,
      ),
      body: items.isEmpty 
          ? Center(child: Icon(Icons.list_alt, size: 80, color: Colors.teal.withValues(alpha: 0.3)))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final currentItem = items[index];
                return Card(
                  elevation: 3,
                  shadowColor: Colors.teal.withValues(alpha: 0.2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.teal.shade50,
                      child: Text(
                        currentItem['name'].isNotEmpty ? currentItem['name'][0].toUpperCase() : '?',
                        style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    title: Text(
                      currentItem['name'], 
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        currentItem['price'], 
                        style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500)
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orangeAccent),
                          onPressed: () => showForm(currentItem['id']),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () => _deleteItem(currentItem['id']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () => showForm(null),
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }
}