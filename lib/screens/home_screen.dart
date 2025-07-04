import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final greet=Provider<String>((ref){return "Hello";});
final status=Provider<int>((ref){return 12;});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final text=ref.watch(greet);
    final age=ref.watch(status);
    return Center(child:  Text(text+" "+age.toString()),);
  }
}

class HomeScreenStfl extends ConsumerStatefulWidget{
  const HomeScreenStfl({super.key});
  @override
  ConsumerState<HomeScreenStfl> createState()=>_HomeScreenStflState();
}
  class _HomeScreenStflState extends ConsumerState<HomeScreenStfl>{
    @override
    Widget build(BuildContext context) {
      final text=ref.watch(greet);
      final age=ref.watch(status);
      return Center(child:  Text(text+" from Stateful Widget "+age.toString()),);
  }

}