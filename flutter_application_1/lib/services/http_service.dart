import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

Map<String, dynamic> parseJson(String responseBody) {
  try {
    return json.decode(responseBody) as Map<String, dynamic>;
  } catch (e) {
    throw Exception('Failed to parse JSON: $e');
  }
}

Future<UserModel> fetchUser() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
    headers: {
      "Accept": "application/json",
    },
  );

  if (response.statusCode == 200) {
    final Map<String, dynamic> jsonMap = parseJson(response.body);
    return UserModel.fromJson(jsonMap);
  } else {
    throw Exception('Failed: ${response.statusCode}');
  }
}