/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 21/12/2026 1:51 PM
 ==================================================================
*/
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserController extends Notifier<String> {
  UserController(this.id);
  final int id; // String + int together

  @override
  String build() => '${id}';
}

final userProvider = NotifierProvider.family<UserController, String, int>(
  UserController.new,
);


// just in case we need to send to the controller object
class Car {
  final String model;
  final int year;

  Car({required this.model, required this.year});
}