import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'faviourtie_provider.dart';

class FavouriteScreen extends ConsumerWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allItemsList = ref.watch(favProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Favourite App"), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(favProvider.notifier).addItem();
        },
        child: Icon(Icons.add),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                hint: Text("Search......"),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {},
            ),
            Expanded(
              child: ListView.builder(
                itemCount: allItemsList.favItems.length,
                itemBuilder: (ctx, index) {
                  final item=allItemsList.favItems[index];
                  return const ListTile(
                    title: Text("Hello"),
                    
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
