import 'package:firebase_auth_demo/features/sign_login/domain/entities/user_entity.dart';

abstract class AuthDatasourceRepository {
  Future<UserEntity?> signInWithGoogle();
  Future<void> signOut();
  Future<UserEntity?> signInWithEmailAndPassword(String email, String password);
  Future<UserEntity?> loginWithEmailAndPassword(String email, String password);
  Future<UserEntity?> loginWithPhoneNumber(String phoneNumber);
  Future<void> verifyPhoneNumber(String verificationId, String smsCode);
}
