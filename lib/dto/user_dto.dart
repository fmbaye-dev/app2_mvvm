class UserDto {
  final int id;
  final String name;
  final String email;
  final String username;

  UserDto({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
    );
  }

  Map<String, dynamic> toJson(UserDto userDto) {
    return {
      'id': userDto.id,
      'name': userDto.name,
      'email': userDto.email,
      'username': userDto.username,
    };
  }
}
