import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_basic/api_implementation/api_screen.dart';
import 'package:riverpod_basic/future_screen/future_screen.dart';

import 'family_prov/fam_screen.dart';
import 'faviourite/favourtie_screen.dart';
import 'screens/curd_screen.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Welcome"), centerTitle: true),
        body: FamScreen(),
      ),
    );
  }
}
