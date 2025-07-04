import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_basic/api_implementation/data_model.dart';
import 'package:http/http.dart' as http;

final apiProvider = FutureProvider<List<DataModel>>((ref) async {
  try {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      List<DataModel> getModel = data
          .map((e) => DataModel.fromJson(e))
          .toList();
      return getModel;
    } else {
      throw Exception('Internet Error');
    }
  } catch (e) {
    throw Exception(e);
  }
});
