import 'dart:convert';
import 'package:app/modals/user.dart';
import 'package:app/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../constant.dart';

class UserProvider extends ChangeNotifier {
  bool hidePassword = true;
  final formkey = GlobalKey<FormState>();
  String username = '', password = '';
  bool isLoading = false;

  Future<void> login(BuildContext context) async {
    if (formkey.currentState != null && formkey.currentState!.validate()) {
      formkey.currentState!.save();

      isLoading = true;
      notifyListeners();

      try {
        final response = await http.post(
          Uri.parse('$KEndPointUrl/login.php'),
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
          },
          body: {
            'action': 'Login',
            'username': username,
            'password': password,
          },
        );

        isLoading = false;
        notifyListeners();

        print('Response: ${response.body}');
        print('Status code: ${response.statusCode}');

        if (response.statusCode == 200) {
          final decodeData = jsonDecode(response.body);
          User curentUser = User.fromJson(decodeData);

          // ✅ Correct navigation using route name
          Navigator.popAndPushNamed(context, HomeScreen.id);

          print(curentUser.token); // Optional debug print
        } else {
          // Show error to user
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Login failed: ${response.body}")),
          );
        }
      } catch (e) {
        isLoading = false;
        notifyListeners();

        // Show exception error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${e.toString()}")),
        );
      }
    }
  }
}
