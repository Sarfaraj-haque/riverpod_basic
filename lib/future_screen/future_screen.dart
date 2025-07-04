import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_basic/future_screen/future_provider.dart';

class FutureScreen extends ConsumerWidget {
  const FutureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.invalidate(stockProvider);
        },
        child: Icon(Icons.refresh),
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final provider = ref.watch(stockProvider);
          return Center(
            child: provider.when(
              skipLoadingOnRefresh: false,
              data: (value) => Center(
                child: Text(value.toString(), style: TextStyle(fontSize: 24)),
              ),
              error: (error, stackTrace) => Text(error.toString()),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          );
        },
      ),
    );
  }
}
