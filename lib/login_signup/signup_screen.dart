import 'package:flutter/material.dart';
import 'package:flutter_signin_button/flutter_signin_button.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // 🎨 Theme Colors
  static const Color primaryColor = Color(0xD8FF8A00);
  static const Color bgColor = Color(0xff0F0F0F);
  static const Color cardColor = Color(0xFF1A1A1A);

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscureText = true;
  String? _nameError;
  String? _emailError;
  String? _passwordError;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: primaryColor,
          selectionHandleColor: primaryColor,
          selectionColor: primaryColor.withOpacity(0.3),
        ),
      ),
      child: Scaffold(
        backgroundColor: bgColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 10),

                /// Logo
                Image.asset(
                  'assets/logo/loginlogo.png',
                  height: 150,
                ),
                Transform.translate(
                  offset: const Offset(0, -45),
                  child: const Text(
                    "Create your fitness account",
                    style: TextStyle(color: Colors.white54),
                  ),
                ),

                const SizedBox(height: 10),

                /// Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      /// Toggle Login / Register
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    _smoothRoute(const LoginScreen()),
                                  );
                                },
                                child: const Text(
                                  "Login",
                                  style: TextStyle(color: Colors.white54),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  color: primaryColor,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Text(
                                  "Register",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// Full Name
                      _inputLabel("Full Name"),
                      _inputField(
                        controller: _nameController,
                        hint: "Rahul Dude",
                        icon: Icons.person_outline,
                        errorText: _nameError,
                      ),

                      const SizedBox(height: 20),

                      /// Email
                      _inputLabel("Email"),
                      _inputField(
                        controller: _emailController,
                        hint: "@gmail.com",
                        icon: Icons.email_outlined,
                        errorText: _emailError,
                      ),

                      const SizedBox(height: 20),

                      /// Password
                      _inputLabel("Password"),
                      _passwordField(),

                      const SizedBox(height: 30),

                      /// Create Account
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _validateAndSignUp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            "Create Account",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// Divider
                      Row(
                        children: const [
                          Expanded(child: Divider(color: Colors.white24)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "Or",
                              style: TextStyle(color: Colors.white54),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.white24)),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// Google Sign Up
                      SizedBox(
                        width: double.infinity,
                        child: SignInButtonBuilder(
                          text: "Continue with Google",
                          icon: Icons.g_mobiledata,
                          onPressed: () {},
                          backgroundColor: Colors.grey.shade900,
                          textColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Label
  Widget _inputLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }

  /// Input Field
  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    String? errorText,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: isPassword ? _obscureText : false,
          cursorColor: primaryColor,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white38),
            prefixIcon: Icon(icon, color: Colors.white54),
            suffixIcon: isPassword
                ? IconButton(
              icon: Icon(
                _obscureText
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: Colors.white54,
              ),
              onPressed: () =>
                  setState(() => _obscureText = !_obscureText),
            )
                : null,
            filled: true,
            fillColor: Colors.black,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        if (errorText != null) _errorText(errorText),
      ],
    );
  }

  /// Password Field
  Widget _passwordField() {
    return _inputField(
      controller: _passwordController,
      hint: "••••••••",
      icon: Icons.lock_outline,
      isPassword: true,
      errorText: _passwordError,
    );
  }

  /// Validation
  void _validateAndSignUp() {
    setState(() {
      _nameError = null;
      _emailError = null;
      _passwordError = null;

      final name = _nameController.text.trim();
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      if (name.isEmpty) {
        _nameError = "Full name is required";
      }

      if (!email.endsWith('@gmail.com')) {
        _emailError = "Email must end with @gmail.com";
      }

      if (password.length < 8) {
        _passwordError = "Password must be at least 8 characters";
      } else if (!RegExp(
        r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>]).{8,}$',
      ).hasMatch(password)) {
        _passwordError =
        "Password must contain letters, numbers & symbols";
      }

      if (_nameError == null &&
          _emailError == null &&
          _passwordError == null) {
        Navigator.pushReplacement(
          context,
          _smoothRoute(const LoginScreen()),
        );
      }
    });
  }

  /// Error Text
  Widget _errorText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, left: 12),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.redAccent,
          fontSize: 12,
        ),
      ),
    );
  }

  /// Smooth Page Transition
  Route _smoothRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (_, animation, __) => page,
      transitionsBuilder: (_, animation, __, child) {
        final slide = Tween<Offset>(
          begin: const Offset(-1, 0),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
        );

        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
    );
  }
}