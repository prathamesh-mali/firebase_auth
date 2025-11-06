import 'package:firebase_auth_demo/features/sign_login/domain/repository/repository.dart';

import '../entities/user_entity.dart';

class SignInWithGoogleUseCase {
  final AuthDatasourceRepository repository;

  SignInWithGoogleUseCase(this.repository);

  Future<UserEntity?> signInWithGoogle() async {
    return await repository.signInWithGoogle();
  }

  Future<UserEntity?> signInWithEmailAndPassword(
    String email,
    String password,
  ) {
    return repository.signInWithEmailAndPassword(email, password);
  }

  Future<UserEntity?> loginWithEmailAndPassword(String email, String password) {
    return repository.loginWithEmailAndPassword(email, password);
  }

  Future<void> signOut() async {
    await repository.signOut();
  }

  Future<UserEntity?> loginWithPhoneNumber(String phoneNumber) {
    return repository.loginWithPhoneNumber(phoneNumber);
  }

  Future<void> verifyPhoneNumber(String verificationId, String smsCode) {
    return repository.verifyPhoneNumber(verificationId, smsCode);
  }
}
