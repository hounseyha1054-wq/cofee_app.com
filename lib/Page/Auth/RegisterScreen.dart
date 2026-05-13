import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<RegisterScreen> {
  bool isLogin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              // --- Dynamic Header ---
              Text(
                isLogin ? "Welcome Back" : "Create Account",
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4E342E), // Rich Coffee Brown
                ),
              ),
              Text(
                isLogin
                    ? "Fill in your details to stay caffeinated."
                    : "Join our coffee community today!",
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 40),

              // --- Form Fields ---
              if (!isLogin) ...[
                _buildLabel("Full Name"),
                TextFormField(
                  decoration: _inputStyle("John Doe", Icons.badge_outlined),
                ),
                const SizedBox(height: 20),
              ],

              _buildLabel("Email Address"),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: _inputStyle(
                  "name@example.com",
                  Icons.email_outlined,
                ),
              ),

              const SizedBox(height: 20),

              _buildLabel("Password"),
              TextFormField(
                obscureText: true,
                decoration: _inputStyle("••••••••", Icons.lock_outline),
              ),

              if (!isLogin) ...[
                const SizedBox(height: 20),
                _buildLabel("Confirm Password"),
                TextFormField(
                  obscureText: true,
                  decoration: _inputStyle("Re-type password", Icons.lock_reset),
                ),
              ],

              const SizedBox(height: 40),

              // --- Main Action Button ---
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4E342E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    isLogin ? "Sign In" : "Create Account",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // --- Toggle Switch ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isLogin ? "New to T-Cap? " : "Already have an account? ",
                  ),
                  GestureDetector(
                    onTap: () => setState(() => isLogin = !isLogin),
                    child: Text(
                      isLogin ? "Register" : "Login",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4E342E),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable UI Helpers
  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
    );
  }

  InputDecoration _inputStyle(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color(0xFF8D6E63)),
      filled: true,
      fillColor: const Color(0xFFFBFBFB),
      contentPadding: const EdgeInsets.symmetric(vertical: 18),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF4E342E), width: 2),
      ),
    );
  }
}
