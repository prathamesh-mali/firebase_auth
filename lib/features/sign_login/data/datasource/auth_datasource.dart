import 'package:firebase_auth_demo/features/sign_login/data/model/user_data_model.dart';

abstract class AuthDatasource {
  // MARK: - Sign In with Google
  Future<UserModel?> signInWithGoogle();

  // MARK: - Sign Out
  Future<void> signOut();

  // MARK: - Sign In with Email and Password
  Future<UserModel?> signInWithEmailAndPassword(String email, String password);

  // MARK: - Login with Email and Password
  Future<UserModel?> loginWithEmailAndPassword(String email, String password);

  // MARK: - login with Phone Number
  Future<UserModel?> loginWithPhoneNumber(String phoneNumber);

  // MARK: - Verify Phone Number
  Future<void> verifyPhoneNumber(String verificationId, String smsCode);
}
