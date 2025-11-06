import 'package:firebase_auth_demo/features/sign_login/data/datasource/auth_datasource.dart';
import 'package:firebase_auth_demo/features/sign_login/domain/entities/user_entity.dart';
import 'package:firebase_auth_demo/features/sign_login/domain/repository/repository.dart';

class AuthDatasourceRepositoryImpl implements AuthDatasourceRepository {
  final AuthDatasource remoteDataSource;

  AuthDatasourceRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity?> signInWithGoogle() async {
    return await remoteDataSource.signInWithGoogle();
  }

  @override
  Future<void> signOut() async {
    await remoteDataSource.signOut();
  }

  @override
  Future<UserEntity?> signInWithEmailAndPassword(
    String email,
    String password,
  ) {
    return remoteDataSource.signInWithEmailAndPassword(email, password);
  }

  @override
  Future<UserEntity?> loginWithEmailAndPassword(String email, String password) {
    return remoteDataSource.loginWithEmailAndPassword(email, password);
  }

  @override
  Future<UserEntity?> loginWithPhoneNumber(String phoneNumber) {
    return remoteDataSource.loginWithPhoneNumber(phoneNumber);
  }

  @override
  Future<void> verifyPhoneNumber(String verificationId, String smsCode) {
    return remoteDataSource.verifyPhoneNumber(verificationId, smsCode);
  }
}
