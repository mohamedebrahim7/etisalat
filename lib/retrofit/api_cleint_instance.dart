/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 27/12/2026 11:34 AM
 ==================================================================
*/
import 'package:dio/dio.dart';
import 'package:etisalat/retrofit/api_client.dart';


final apiClient = ApiClient(Dio(
  BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ),
));