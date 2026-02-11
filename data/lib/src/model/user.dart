part of 'model.dart';

@JsonSerializable()
class ForgotPassword {
  String email;
  int type;

  ForgotPassword({
    required this.email,
    required this.type,
  });

  factory ForgotPassword.fromJson(Map<String, dynamic> json) => _$ForgotPasswordFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordToJson(this);
}

@JsonSerializable()
class User {
  @JsonKey(name: "_id")
  final String id;
  final String firstName;
  final String image;
  final String email;
  final String? country;
  final int? ratingCount;
  final double? averageRating;
  @JsonKey(name: "createdAt")
  final String? createdAt;

  User({
    required this.id,
    required this.firstName,
    this.image = "",
    required this.email,
    this.country,
    this.ratingCount,
    this.averageRating,
    this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
