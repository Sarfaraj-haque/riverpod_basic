import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final counter = StateProvider<int>((ref) {
  return 0;
});
final switchProvider = StateProvider<bool>((ref) => false);

//Stateless Class
class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print('this is printing once');
    return Center(
      child: Container(
        color: Colors.red,
        width: 600,
        height: 600,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Consumer(
              builder: (ctx, ref, child) {
                print('This is printing Multi times');
                final count = ref.watch(counter);
                return Text(count.toString());
              },
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  flex: 1,
                  child: ElevatedButton.icon(
                    label: Text('Increment'),
                    onPressed: () {
                      ref.read(counter.notifier).state++;
                    },
                    icon: Icon(Icons.add),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: ElevatedButton.icon(
                    label: Text('Decrement'),
                    onPressed: () {
                      if (ref.read(counter.notifier).state > 0) {
                        ref.read(counter.notifier).state--;
                      }
                    },
                    icon: Icon(Icons.add),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//Statefull Class
class CounterStatefulScreen extends ConsumerStatefulWidget {
  const CounterStatefulScreen({super.key});

  @override
  ConsumerState<CounterStatefulScreen> createState() =>
      _CounterStatefulScreenState();
}

class _CounterStatefulScreenState extends ConsumerState<CounterStatefulScreen> {
  @override
  Widget build(BuildContext context) {
    final count = ref.watch(counter);
    final isSwitched = ref.watch(switchProvider);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(count.toString()),
        Switch(
          value: isSwitched,
          onChanged: (value) {
            ref.read(switchProvider.notifier).state = value;
          },
        ),
        ElevatedButton.icon(
          label: Text("Increment"),
          onPressed: () {
            ref.read(counter.notifier).state++;
          },
          icon: Icon(Icons.add),
        ),
        ElevatedButton.icon(
          label: Text("Decrement "),
          onPressed: () {
            ref.read(counter.notifier).state++;
          },
          icon: Icon(Icons.add),
        ),
      ],
    );
  }
}
