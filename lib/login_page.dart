import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLogin = true;
  bool _agreeTerms = false;

  final _formKey = GlobalKey<FormState>();

  // Input controllers
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailOrPhoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _retypePasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailOrPhoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _retypePasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = Colors.white.withOpacity(0.7);

    // Gradient for backgrounds/buttons
    final greenGradient = LinearGradient(
      colors: [Color(0xFF1B403B), Color(0xFF2A665E)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: greenGradient,
            ),
          ),

          // Content with safe area and scroll
          SafeArea(
            child: SingleChildScrollView(
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 500),
                child: _isLogin ? _buildLoginView(borderColor, greenGradient) : _buildRegisterView(borderColor, greenGradient),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginView(BorderSideColor, LinearGradient greenGradient) {
    final borderRadius = BorderRadius.circular(30);
    return Container(
      key: ValueKey('login'),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      width: double.infinity,
      // Height to roughly fill screen
      height: MediaQuery.of(context).size.height,
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                // Circle background for title
                Center(
                  child: Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'eXBen\nmovie',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ),
                ),
                // Paper airplane icon top right
                Positioned(
                  right: 20,
                  top: 20,
                  child: Icon(
                    Icons.send_rounded,
                    color: Colors.white.withOpacity(0.6),
                    size: 34,
                  ),
                ),

                // Three dots top left
                Positioned(
                  left: 20,
                  top: 20,
                  child: Row(
                    children: List.generate(
                      3,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 3),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            flex: 4,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Email or Phone
                    _customTextField(
                      controller: _emailOrPhoneController,
                      hintText: "Email or Phone",
                      icon: Icons.person_outline,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    SizedBox(height: 16),
                    // Password
                    _customTextField(
                      controller: _passwordController,
                      hintText: "Password",
                      icon: Icons.lock_outline,
                      obscureText: true,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    SizedBox(height: 12),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // Forgot password handler
                        },
                        child: Text('Forgot Password?', style: TextStyle(color: Colors.grey[600])),
                      ),
                    ),
                    SizedBox(height: 12),

                    // Login Button
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF1B403B), Color(0xFF2A665E)],
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            if (_emailOrPhoneController.text == 'arip@gmail.com' && _passwordController.text == '12345') {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => HomePage()),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Invalid email or password')),
                              );
                            }
                          }
                        },
                        child: Text(
                          'Login',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),

                    GestureDetector(
                      onTap: () => setState(() => _isLogin = false),
                      child: Text(
                        'Don\'t have an account? Register',
                        style: TextStyle(
                          color: Colors.grey[700],
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegisterView(BorderSideColor, LinearGradient greenGradient) {
    return Container(
      key: ValueKey('register'),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      width: double.infinity,
      height: MediaQuery.of(context).size.height,
      child: Column(
        children: [
          // Top container with title + close icon
          Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: greenGradient,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    'eXBen\nmovie',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ),
                // Close icon top right
                Positioned(
                  right: 20,
                  top: 20,
                  child: GestureDetector(
                    onTap: () => setState(() => _isLogin = true),
                    child: Icon(
                      Icons.close,
                      color: Colors.white.withOpacity(0.9),
                      size: 28,
                    ),
                  ),
                ),
                // Three dots top left
                Positioned(
                  left: 20,
                  top: 20,
                  child: Row(
                    children: List.generate(
                      3,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 3),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Form content white background
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    _customTextField(
                      controller: _fullNameController,
                      hintText: 'Full Name',
                      icon: Icons.person_outline,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    SizedBox(height: 16),
                    _customTextField(
                      controller: _emailController,
                      hintText: 'Email Address',
                      icon: Icons.email_outlined,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    SizedBox(height: 16),
                    _customTextField(
                      controller: _passwordController,
                      hintText: 'Password',
                      icon: Icons.lock_outline,
                      obscureText: true,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    SizedBox(height: 16),
                    _customTextField(
                      controller: _retypePasswordController,
                      hintText: 'Retype Password',
                      icon: Icons.lock_outline,
                      obscureText: true,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    SizedBox(height: 16),

                    // Terms checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: _agreeTerms,
                          onChanged: (val) {
                            setState(() {
                              _agreeTerms = val ?? false;
                            });
                          },
                          activeColor: Color(0xFF2A665E),
                        ),
                        Flexible(
                          child: Text.rich(
                            TextSpan(
                              text: 'I agree to the ',
                              style: TextStyle(fontSize: 14),
                              children: [
                                TextSpan(
                                  text: 'Terms & Privacy',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                    color: Color(0xFF1B403B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: _agreeTerms
                            ? greenGradient
                            : LinearGradient(colors: [Colors.grey.shade400, Colors.grey.shade400]),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: _agreeTerms
                            ? () {
                                if (_formKey.currentState!.validate()) {
                                  // Register logic here
                                }
                              }
                            : null,
                        child: Text(
                          'Daftar',
                          style: TextStyle(
                            fontSize: 20,
                            color: _agreeTerms ? Colors.white : Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),
                    Center(
                      child: GestureDetector(
                        onTap: () => setState(() => _isLogin = true),
                        child: Text(
                          'Have an account? Sign In',
                          style: TextStyle(
                            color: Color(0xFF1B403B),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _customTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    BorderRadius? borderRadius,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Color(0xFF1B403B)),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[500]),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(30),
          borderSide: BorderSide(color: Color(0xFF1B403B), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(30),
          borderSide: BorderSide(color: Color(0xFF2A665E), width: 2),
        ),
      ),
      validator: (val) {
        if (val == null || val.isEmpty) {
          return 'Field cannot be empty';
        }
        if (hintText == "Retype Password" && val != _passwordController.text) {
          return 'Passwords do not match';
        }
        return null;
      },
    );
  }
}