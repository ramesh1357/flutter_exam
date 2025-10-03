import 'dart:convert';

import 'package:flutter_exam/model/home_model.dart';
import 'package:http/http.dart' as http;

class HomeRespository {
  final String baseUrl="http://jsonplaceholder.typicode.com/posts";
  Future<List<HomeModel>> fetchUsers() async {
  try {
    final response = await http.get(Uri.parse(baseUrl));
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => HomeModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load: ${response.statusCode}");
    }
  } catch (e) {
    print('Error in fetchUsers: $e');
    throw Exception("Failed to load: $e");
  }
}

  
}