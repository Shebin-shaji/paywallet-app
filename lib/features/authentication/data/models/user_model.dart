import 'package:paywallet_app/features/authentication/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.phoneNumber,
    super.name,
    super.hasMpin,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      name: json['name'] as String?,
      hasMpin: json['has_mpin'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'phone_number': phoneNumber,
    'name': name,
    'has_mpin': hasMpin,
  };
}

