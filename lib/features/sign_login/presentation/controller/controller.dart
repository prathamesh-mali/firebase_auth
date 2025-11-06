import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_demo/features/sign_login/data/datasource/auth_datasource.dart';
import 'package:firebase_auth_demo/features/sign_login/domain/repository/repository.dart';
import 'package:firebase_auth_demo/features/sign_login/domain/usecase/sign_usecase.dart';
import 'package:get/get.dart';
import '../../domain/entities/user_entity.dart';

class AuthController extends GetxController {
  final isLoading = false.obs;
  RxBool codeSent = false.obs;
  final user = Rxn<UserEntity>();
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  late final SignInWithGoogleUseCase _signInWithGoogleUseCase;
  late final AuthDatasource _authDatasource;

  @override
  void onInit() {
    // Get dependencies from GetX service locator (injected by AuthBinding)
    final repository = Get.find<AuthDatasourceRepository>();
    _authDatasource = Get.find<AuthDatasource>();
    _signInWithGoogleUseCase = SignInWithGoogleUseCase(repository);
    super.onInit();
  }

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final result = await _signInWithGoogleUseCase.signInWithGoogle();
      if (result != null) {
        user.value = result;
        Get.snackbar("Welcome", "${result.name}");
        Get.offNamed('/welcome-home', arguments: result);
      } else {
        Get.snackbar("Cancelled", "Google sign-in cancelled");
      }
    } catch (e) {
      log(e.toString());
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithEmailAndPassword(String email, String password) async {
    try {
      isLoading.value = true;
      final result = await _signInWithGoogleUseCase.signInWithEmailAndPassword(
        email,
        password,
      );
      if (result != null) {
        user.value = result;
        Get.snackbar("Welcome", "${result.name}");
        Get.offNamed('/welcome-home', arguments: result);
      } else {
        Get.snackbar("Error", "Invalid email or password");
      }
    } catch (e) {
      log(e.toString());
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    try {
      isLoading.value = true;
      final result = await _signInWithGoogleUseCase.loginWithEmailAndPassword(
        email,
        password,
      );
      if (result != null) {
        user.value = result;
        Get.snackbar("Welcome Back", "${result.name}");
        Get.offNamed('/welcome-home', arguments: result);
      } else {
        Get.snackbar("Error", "Invalid email or password");
      }
    } catch (e) {
      log(e.toString());
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      await _authDatasource.signOut();
      user.value = null;
      Get.offNamed("/login");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> loginWithPhoneNumber(String phoneNumber) async {
    try {
      isLoading.value = true;
      await _signInWithGoogleUseCase.loginWithPhoneNumber(phoneNumber);
      codeSent.value = true;
      Get.snackbar("Info", "OTP sent to $phoneNumber");
    } catch (e) {
      log(e.toString());
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyPhoneNumber(String verificationId, String smsCode) async {
    try {
      isLoading.value = true;
      await _signInWithGoogleUseCase.verifyPhoneNumber(verificationId, smsCode);
      final currentUser = firebaseAuth.currentUser;
      if (currentUser != null) {
        final userModel = UserEntity(
          uid: currentUser.uid,
          name: currentUser.phoneNumber ?? 'Phone User',
          email: currentUser.email ?? '',
        );
        user.value = userModel;
        Get.snackbar("Welcome", "${userModel.name}");
        Get.offNamed('/welcome-home', arguments: userModel);
      } else {
        Get.snackbar("Error", "Failed to sign in with phone number");
      }
    } catch (e) {
      log(e.toString());
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
