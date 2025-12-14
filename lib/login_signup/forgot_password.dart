import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // 🎨 Theme Colors
  static const Color primaryColor = Color(0xD8FF8A00);
  static const Color bgColor = Color(0xff0F0F0F);
  static const Color cardColor = Color(0xFF1A1A1A);

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _otpControllers = List.generate(4, (_) => TextEditingController());
  final _otpFocusNodes = List.generate(4, (_) => FocusNode());

  bool _obscureText = true;

  String? _emailError;
  String? _otpError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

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
        appBar: AppBar(
          backgroundColor: bgColor,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          title: const Text(
            "Reset Password",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 20),

                /// Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Forgot your password?",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Enter your email and verification code",
                        style: TextStyle(color: Colors.white54),
                      ),

                      const SizedBox(height: 30),

                      /// Email
                      _inputLabel("Email"),
                      _inputField(
                        controller: _emailController,
                        hint: "@gmail.com",
                        icon: Icons.email_outlined,
                        errorText: _emailError,
                      ),

                      const SizedBox(height: 25),

                      /// OTP
                      _inputLabel("4-digit Code"),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          4,
                              (index) => _otpBox(index),
                        ),
                      ),
                      if (_otpError != null) _errorText(_otpError!),

                      const SizedBox(height: 25),

                      /// Password
                      _inputLabel("New Password"),
                      _passwordField(),
                      if (_passwordError != null)
                        _errorText(_passwordError!),

                      const SizedBox(height: 30),

                      /// Reset Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _validateAndReset,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            "Reset Password",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// OTP Box
  Widget _otpBox(int index) {
    return SizedBox(
      width: 55,
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _otpFocusNodes[index],
        keyboardType: TextInputType.number,
        maxLength: 1,
        textAlign: TextAlign.center,
        cursorColor: primaryColor,
        style: const TextStyle(color: Colors.white, fontSize: 20),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: Colors.black,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 3) {
              _otpFocusNodes[index + 1].requestFocus();
            } else {
              _otpFocusNodes[index].unfocus();
            }
          }
        },
      ),
    );
  }

  /// Label
  Widget _inputLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }

  /// Standard Input
  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          cursorColor: primaryColor,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white38),
            prefixIcon: Icon(icon, color: Colors.white54),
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
    return TextField(
      controller: _passwordController,
      obscureText: _obscureText,
      cursorColor: primaryColor,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: "••••••••",
        hintStyle: const TextStyle(color: Colors.white38),
        prefixIcon: const Icon(Icons.lock_outline, color: Colors.white54),
        filled: true,
        fillColor: Colors.black,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility_off : Icons.visibility,
            color: Colors.white54,
          ),
          onPressed: () =>
              setState(() => _obscureText = !_obscureText),
        ),
      ),
    );
  }

  /// Validation
  void _validateAndReset() {
    setState(() {
      _emailError = null;
      _otpError = null;
      _passwordError = null;

      final email = _emailController.text.trim();
      final otp = _otpControllers.map((e) => e.text).join();
      final password = _passwordController.text;

      if (!email.endsWith('@gmail.com')) {
        _emailError = "Email must end with @gmail.com";
      }

      if (!RegExp(r'^\d{4}$').hasMatch(otp)) {
        _otpError = "Enter a valid 4-digit code";
      }

      if (password.length < 8) {
        _passwordError = "Password must be at least 8 characters";
      } else if (!RegExp(
        r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>]).{8,}$',
      ).hasMatch(password)) {
        _passwordError =
        "Password must contain letters, numbers & symbols";
      }

      if (_emailError == null &&
          _otpError == null &&
          _passwordError == null) {
        debugPrint("Password reset success");
        Navigator.pop(context);
      }
    });
  }

  /// Error Text
  Widget _errorText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, left: 12),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.redAccent,
          fontSize: 12,
        ),
      ),
    );
  }
}