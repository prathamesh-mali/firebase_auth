import 'dart:ui';
import 'package:firebase_auth_demo/features/sign_login/presentation/controller/controller.dart';
import 'package:firebase_auth_demo/features/sign_login/presentation/pages/sign.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation1;
  late Animation<double> _animation2;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  late TextEditingController _phoneController;
  late TextEditingController _otpController;

  final authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();

    // Animation controller for looping bounce effect
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    // First circle (orange/red) moves vertically with a bounce
    _animation1 = Tween<double>(
      begin: 0,
      end: 60,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _animation2 = Tween<double>(
      begin: 40,
      end: 100,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _phoneController = TextEditingController();
    _otpController = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: [
              // Orange circle (moves vertically)
              Positioned(
                top: 20,
                right: -50 + _animation2.value,
                child: Container(
                  width: 300,
                  height: 300,
                  decoration: const BoxDecoration(
                    color: Colors.deepOrangeAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Purple circle (moves diagonally)
              Positioned(
                // top: 400 - _animation2.value,
                top: 400,
                right: -50 + _animation2.value,
                child: Container(
                  width: 300 + _animation1.value,
                  height: 300 + _animation1.value,
                  decoration: BoxDecoration(
                    color: Colors.purpleAccent.shade100,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Left red circle (static)
              Positioned(
                top: 200,
                left: -50 + _animation2.value,
                child: SizedBox(
                  width: 300,
                  height: 300,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),

              // Blurred overlay + Login UI
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 200, sigmaY: 200),
                child: Container(
                  color: Colors.black26,
                  width: double.infinity,
                  height: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        margin: const EdgeInsets.symmetric(horizontal: 30),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            const Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 20),
                            SingleChildScrollView(
                              child: DefaultTabController(
                                length: 2,
                                child: Builder(
                                  builder: (context) {
                                    final tabController =
                                        DefaultTabController.of(context);
                                    final currentIndex = tabController.index;

                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(
                                              100,
                                            ),
                                          ),
                                          child: const TabBar(
                                            dividerColor: Color(0x9FF8BBA8),
                                            indicatorSize:
                                                TabBarIndicatorSize.tab,
                                            indicator: BoxDecoration(
                                              color: Color(0x9FF8BBA8),
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(10),
                                                topRight: Radius.circular(10),
                                              ),
                                            ),
                                            labelStyle: TextStyle(
                                              fontSize: 14,
                                              color: Colors.deepOrange,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            tabs: [
                                              Tab(text: "Email"),
                                              Tab(text: "Phone"),
                                            ],
                                          ),
                                        ),
                                        // Wrap TabBarView with IntrinsicHeight
                                        SizedBox(
                                          height: currentIndex == 0
                                              ? 220
                                              : (authController.codeSent.value
                                                    ? 280
                                                    : 180),
                                          child: TabBarView(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            children: [
                                              buildEmailTab(),
                                              buildPhoneTab(),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Flexible(
                                  child: Divider(color: Colors.grey.shade100),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Or",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Flexible(
                                  child: Divider(color: Colors.grey.shade100),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Obx(() {
                              return GestureDetector(
                                onTap: authController.isLoading.value
                                    ? null
                                    : () {
                                        authController.signInWithGoogle();
                                      },
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(40),
                                    border: Border.all(color: Colors.black26),
                                  ),
                                  child: authController.isLoading.value
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SizedBox(
                                              width: 16,
                                              height: 16,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Colors
                                                    .deepOrangeAccent
                                                    .shade100,
                                              ),
                                            ),
                                          ],
                                        )
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Sign with Google",
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                              ),
                                            ),
                                            SizedBox(width: 10),
                                            Icon(
                                              FontAwesomeIcons.google,
                                              size: 16,
                                            ),
                                          ],
                                        ),
                                ),
                              );
                            }),
                            const SizedBox(height: 10),
                            GestureDetector(
                              onTap: () {},
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  border: Border.all(color: Colors.black26),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Sign with Apple",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Icon(FontAwesomeIcons.apple, size: 16),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),

                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Don't have an account? ",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 11,
                                    ),
                                  ),
                                  TextSpan(
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Get.to(SignInScreen(), opaque: true);
                                      },
                                    text: "Sign Up",
                                    style: TextStyle(
                                      color: Colors.blue,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget buildEmailTab() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 20),
        TextFormField(
          controller: _emailController,
          decoration: inputDecoration("Enter your email..."),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: _passwordController,
          obscureText: true,
          obscuringCharacter: "*",
          decoration: inputDecoration("Enter your password..."),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            authController.loginWithEmailAndPassword(
              _emailController.text,
              _passwordController.text,
            );
          },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            backgroundColor: Colors.deepOrangeAccent,
          ),
          child: const Text(
            "Submit",
            style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
          ),
        ),
      ],
    );
  }

  // Update buildPhoneTab to remove fixed height:
  Widget buildPhoneTab() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 20),
        TextFormField(
          controller: _phoneController,
          decoration: inputDecoration("Enter your phone number..."),
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 20),
        if (authController.codeSent.value) ...[
          TextFormField(
            decoration: inputDecoration("Enter otp..."),
            controller: _otpController,
          ),
          const SizedBox(height: 20),
        ],
        ElevatedButton(
          onPressed: () {
            authController.loginWithPhoneNumber("+91${_phoneController.text}");
          },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            backgroundColor: Colors.deepOrangeAccent,
          ),
          child: const Text(
            "Send OTP",
            style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
          ),
        ),
      ],
    );
  }

  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 14,
        color: Colors.grey.shade400,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(100),
        borderSide: BorderSide(color: Colors.deepOrangeAccent.shade100),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(100),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
    );
  }
}
