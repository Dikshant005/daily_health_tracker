class UserModel {
  final String id;
  final String displayName;
  final String email;
  final String? photoUrl;

  UserModel({
    required this.id,
    required this.displayName,
    required this.email,
    this.photoUrl,
  });

  factory UserModel.fromGoogleSignIn({
    required String id,
    required String displayName,
    required String email,
    String? photoUrl,
  }) {
    return UserModel(
      id: id,
      displayName: displayName,
      email: email,
      photoUrl: photoUrl,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'displayName': displayName,
        'email': email,
        'photoUrl': photoUrl,
      };
}
