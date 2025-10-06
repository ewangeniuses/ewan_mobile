import 'package:ewan_mobile_app/presentation/screens/OtpConfirmScreen.dart';
import 'package:ewan_mobile_app/presentation/widgets/LoginRegisterButton.dart';
import 'package:ewan_mobile_app/presentation/widgets/TextFieldWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/auth_provider.dart';
import 'home/home_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      resizeToAvoidBottomInset: true,
     
      body: SafeArea(
        child: Stack(
          children: [
            // background balls
            BallsWidget(
              size: 100,
              alignment: const Alignment(1.2, 0.2),
              opacity: 0.5,
              color: Theme.of(context).primaryColor,
            ),
            BallsWidget(
              size: 100,
              alignment: const Alignment(-1.2, 0.9),
              opacity: 0.5,
              color: Theme.of(context).primaryColor,
            ),
            BallsWidget(
              size: 50,
              alignment: const Alignment(-1.1, -0.9),
              opacity: 0.5,
              color: Theme.of(context).primaryColor,
            ),

            // scrollable content
            SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Logo
                    SizedBox(
                      height: 100,
                      child: Image.asset('assets/images/1.png'),
                    ),
                    const SizedBox(height: 16),

                    // Illustration
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.3,
                      child: Image.asset(
                        'assets/images/8.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Email field
                    TextFieldWidget(
                      label: "البريد الالكتروني",
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: Icons.email,
                      validator: (value) =>
                          value != null && value.contains("@")
                              ? null
                              : "Enter a valid email",
                    ),
                    const SizedBox(height: 16),

                    // Password field
                    TextFieldWidget(
                      label: "كلمة المرور",
                      controller: _passwordController,
                      keyboardType: TextInputType.text,
                      prefixIcon: Icons.lock,
                      obscureText: _obscurePassword,
                      suffixIcon: _obscurePassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                      suffixIconPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      validator: (value) =>
                          value != null && value.length >= 6
                              ? null
                              : "Enter min. 6 characters",
                    ),

                    // Forgot password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OtpConfirmScreen(
                                  phoneNumber: '+974 1234 5678',
                                ),
                              ),
                            );
                        },
                        child: const Text(
                          "نسيت كلمة المرور",
                          style: TextStyle(
                            fontSize: 16,
                            decoration: TextDecoration.underline,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),

                    // Login button
                    LoginRigisterButton(
                      text: authState.isLoading? "جاري تسجيل الدخول ..." : "تسجيل الدخول",
                      onPressed: () {
                             
                        if (_formKey.currentState!.validate()) {
                          ref.read(authProvider.notifier).login(
                                _emailController.text,
                                _passwordController.text,
                              );
                        }
                      },
                    ),

                    // Register link
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/register');
                      },
                      child: const Text(
                        "ليس لديك حساب؟ سجل الان",
                        style: TextStyle(
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                          color: Colors.grey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Auth state
                    authState.when(
                      data: (user) {
                        if (user != null) {
                          print('--> yes iam');
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const HomeScreen(),
                              ),
                            );
                          });
                        }
                        return const SizedBox.shrink();
                      },
                       loading: () => const SizedBox.shrink(),
                              error: (err, _) {
                                // show error message
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(err.toString())),
                                  );
                                });
                                // ✅ Must still return a widget
                                return const SizedBox.shrink();
                              },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
