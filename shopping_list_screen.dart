import 'package:flutter/material.dart';

class ShoppingListScreen extends StatefulWidget {
  @override
  _ShoppingListScreenState createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  final TextEditingController _ctrl = TextEditingController();

  // Each item has a name and "checked" status
  List<Map<String, dynamic>> items = [
    {'name': 'Spaghetti', 'checked': false},
    {'name': 'Tomato Sauce', 'checked': false},
    {'name': 'Cheese', 'checked': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Shopping List'),
        backgroundColor: Colors.teal,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: "Clear All",
            onPressed: items.isEmpty
                ? null
                : () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Clear All Items?'),
                        content: const Text('This will remove all items from your shopping list.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() => items.clear());
                              Navigator.pop(ctx);
                            },
                            child: const Text('Clear All'),
                          ),
                        ],
                      ),
                    );
                  },
          ),
        ],
      ),
      body: Column(
        children: [
          // 🟢 Add item input
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    decoration: InputDecoration(
                      labelText: 'Add new item',
                      hintText: 'e.g. Milk, Bread...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  icon: const Icon(Icons.add, size: 20),
                  label: const Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    final text = _ctrl.text.trim();
                    if (text.isNotEmpty) {
                      setState(() {
                        items.add({'name': text, 'checked': false});
                        _ctrl.clear();
                      });
                    }
                  },
                ),
              ],
            ),
          ),

          // 🟡 Empty list message
          if (items.isEmpty)
            Expanded(
              child: Center(
                child: Text(
                  '🛒 Your shopping list is empty!',
                  style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                ),
              ),
            )
          else
            // 🟣 List of shopping items
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                itemCount: items.length,
                itemBuilder: (_, i) {
                  final item = items[i];
                  return Dismissible(
                    key: ValueKey(item['name'] + i.toString()),
                    direction: DismissDirection.startToEnd,
                    onDismissed: (_) => setState(() => items.removeAt(i)),
                    background: Container(
                      color: Colors.redAccent,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 20),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    child: Card(
                      elevation: 3,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CheckboxListTile(
                        activeColor: Colors.teal,
                        title: Text(
                          item['name'],
                          style: TextStyle(
                            fontSize: 17,
                            decoration: item['checked']
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: item['checked'] ? Colors.grey : Colors.black,
                          ),
                        ),
                        secondary: Icon(
                          item['checked']
                              ? Icons.check_circle
                              : Icons.shopping_cart_outlined,
                          color:
                              item['checked'] ? Colors.teal : Colors.grey.shade600,
                        ),
                        value: item['checked'],
                        onChanged: (val) {
                          setState(() {
                            item['checked'] = val!;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
