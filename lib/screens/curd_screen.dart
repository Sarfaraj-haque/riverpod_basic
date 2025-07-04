import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'curd_op.dart';

class CurdScreen extends ConsumerWidget {
  const CurdScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(curdProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('CURD App')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(curdProvider.notifier).addItem("New Items");
        },
        child: Icon(Icons.add),
      ),
      body: items.isEmpty
          ? Center(child: Text("No Data Found"))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (ctx, index) {
                final itemDetails = items[index];
                return ListTile(
                  title: Text(itemDetails.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          ref.read(curdProvider.notifier).updateItem('updatedName',itemDetails.id);
                        },
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () {
                          ref.read(curdProvider.notifier).deleteItem(itemDetails.id);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
