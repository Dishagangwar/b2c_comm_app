import 'dart:convert';

import 'package:http/http.dart' as http;

Future<bool> registerUser(
    String name, String email, String password) async {
  final url = Uri.parse("http://10.0.2.2:8001/register");

  try {
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": name,
        "email": email,
        "password": password,
      }),
    );
        print("Status Code: ${response.statusCode}");
    print("Body: ${response.body}");

    if (response.statusCode == 200) {
      return true;   
    } else {
      return false;  
    }
  } catch (e) {
    return false;
  }
   
}