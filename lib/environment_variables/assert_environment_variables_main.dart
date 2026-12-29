/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 29/12/2026 4:43 PM
 ==================================================================
*/
import 'package:flutter/material.dart';

// Environment variables you can access them from anywhere in your app
const apiUrl = String.fromEnvironment('API_URL');
const apiKey = String.fromEnvironment('API_KEY');


void main() {
   EnvCheck();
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


///flutter run -t lib/environment_variables/assert_environment_variables_main.dart --dart-define-from-file=dev.json

class EnvCheck {
  static const apiUrl = String.fromEnvironment('API_URL');
  static const apiKey = String.fromEnvironment('API_KEY');

  const EnvCheck()
      : assert(apiUrl != '' && apiKey != '', '🔴🔴🔴 Missing dev.json or prod.json. Ask your manager. 🔴🔴🔴');
}