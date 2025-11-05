import 'package:firebase_auth_demo/features/sign_login/domain/repository/repository.dart';

import '../entities/user_entity.dart';

class SignInWithGoogleUseCase {
  final AuthDatasourceRepository repository;

  SignInWithGoogleUseCase(this.repository);

  Future<UserEntity?> call() async {
    return await repository.signInWithGoogle();
  }
}
