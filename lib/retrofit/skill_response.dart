/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 2025-10-23 11:27 AM
 ==================================================================
*/

class SkillResponse {
  final List<Skill> data;
  final bool isSuccess;

  SkillResponse({required this.data, required this.isSuccess});

  factory SkillResponse.fromJson(Map<String, dynamic> json) {
    return SkillResponse(
      data: (json['data'] as List<dynamic>)
          .map((item) => Skill.fromJson(item))
          .toList(),
      isSuccess: json['is_success'] ?? false,
    );
  }

  @override
  String toString() {
    return 'SkillResponse{data: $data, isSuccess: $isSuccess}';
  }
}


class Skill {
  final int id;
  final String name;

  Skill({required this.id, required this.name});

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(id: json['id'], name: json['name'] ?? '');
  }

  @override
  String toString() {
    return 'Skill{id: $id, name: $name}';
  }
}