import 'package:firebase_auth_demo/features/sign_login/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.uid, super.name, super.email, super.photoUrl});

  factory UserModel.fromFirebaseUser(user) {
    return UserModel(
      uid: user.uid,
      name: user.displayName,
      email: user.email,
      photoUrl: user.photoURL,
    );
  }
}
