

import 'package:dio/dio.dart';
import 'api_cleint_instance.dart';

Future<void> main() async {



  try {
    final skills = await apiClient.getSkills();
    print(skills.data);
  } on DioException catch (e) {
    print('HTTP ${e.response?.statusCode ?? '-'}: ${e.message}');
  }
}
