import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_demo/features/sign_login/data/datasource/auth_datasource.dart';
import 'package:firebase_auth_demo/features/sign_login/data/datasource/auth_datasource_impl.dart';
import 'package:firebase_auth_demo/features/sign_login/data/repository/repository_impl.dart';
import 'package:firebase_auth_demo/features/sign_login/domain/repository/repository.dart';
import 'package:firebase_auth_demo/features/sign_login/presentation/controller/controller.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<FirebaseAuth>()) {
      Get.put<FirebaseAuth>(FirebaseAuth.instance, permanent: true);
    }

    Get.lazyPut<GoogleSignIn>(() {
      final googleSignIn = GoogleSignIn.instance;
      googleSignIn.initialize();
      return googleSignIn;
    });

    // Register data source
    Get.lazyPut<AuthDatasource>(
      () => AuthRemoteDataSourceImpl(
        firebaseAuth: Get.find(),
        googleSignIn: Get.find(),
      ),
    );

    // Register repository
    Get.lazyPut<AuthDatasourceRepository>(
      () => AuthDatasourceRepositoryImpl(Get.find()),
    );

    // Register controller
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
