import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_basic/api_implementation/api_provider.dart';

class ApiScreen extends ConsumerWidget {
  const ApiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modelData = ref.watch(apiProvider);
    return Scaffold(
      body: modelData.when(
        data: (data) => ListView.builder(
          itemCount: data.length,
          itemBuilder: (ctx, index) {
            final item = data[index];
            return Card(
              child: ListTile(
                title: Text(item.title ?? ""),
                subtitle: Text(item.body ?? ""),
              ),
            );
          },
        ),
        error: (error, stackTrace) => TextButton(
          onPressed: () {
            ref.invalidate(apiProvider);
          },
          child: Icon(Icons.refresh),
        ),
        loading: () => Center(child: const CircularProgressIndicator()),
      ),
    );
  }
}
