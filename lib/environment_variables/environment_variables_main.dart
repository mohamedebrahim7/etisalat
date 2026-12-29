/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 29/12/2026 4:43 PM
 ==================================================================
*/
import 'package:flutter/material.dart';

// Environment variables you can access them from anywhere in your app
const apiUrl = String.fromEnvironment('API_URL');
const apiKey = String.fromEnvironment('API_KEY');

// what will happen if you try to access an environment variable that is not defined?
// like we hit the run  button without have defined the environment variables,

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('API URL: $apiUrl'),
            Text('API Key: $apiKey'),
          ],
        )
      ),
    ),
  ));
}
///flutter run -t lib/environment_variables/environment_variables_main.dart --dart-define-from-file=dev.json
/// flutter run -t lib/environment_variables/environment_variables_main.dart --dart-define-from-file=prod.json
/// flutter build apk --release -t lib/environment_variables/environment_variables_main.dart --dart-define-from-file=prod.json