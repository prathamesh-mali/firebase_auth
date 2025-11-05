import 'package:firebase_auth_demo/features/sign_login/data/model/user_data_model.dart';

abstract class AuthDatasource {
  Future<UserModel?> signInWithGoogle();
  Future<void> signOut();
}
