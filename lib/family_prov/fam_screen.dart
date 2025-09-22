import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fam_provider.dart';

class FamScreen extends ConsumerWidget {
  const FamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text("Family Provider")),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) {
            final variable = ref.watch(familyProvider(2));
            return Text(variable.toString(),style: TextStyle(fontSize: 30),);
          },
        ),
      ),
    );
  }
}
