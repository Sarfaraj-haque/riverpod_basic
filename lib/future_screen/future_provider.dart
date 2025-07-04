import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final fProvider = FutureProvider<List<String>>((ref) async {
  await Future.delayed(const Duration(seconds: 2));
  throw 'Internet Error';
  return ['raj', 'alex', 'marcer', 'single'];
});
final stockProvider = StreamProvider<double>((ref) async* {
  double currentPrice = 100;
  final random = Random();
  while (true) {
    await Future.delayed(Duration(seconds: 1));
    currentPrice += random.nextDouble() * 4 + 2;
    yield double.parse(currentPrice.toStringAsFixed(2));
  }
});
