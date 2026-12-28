import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'skill_response.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: 'https://para-jobs-be-staging.v4.mmd-technology.com')
abstract class ApiClient {
  factory ApiClient(Dio dio, {String? baseUrl}) = _ApiClient;

  @GET('/api/skill')
  Future<SkillResponse> getSkills();
}
