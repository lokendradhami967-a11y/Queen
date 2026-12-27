import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/app_state.dart';
import 'package:my_flutter_app/core/constants.dart';
import 'package:my_flutter_app/core/routes.dart';
import 'package:my_flutter_app/core/theme.dart';

// Why: Unified Login and Sign Up screen for customers, with a quick link to the
// Admin Login flow. Fixed the previous 'const Scaffold' compile error caused by
// referencing mutable state and controllers inside a const widget tree.
class LoginSignupScreen extends StatefulWidget {
  const LoginSignupScreen({super.key});

  @override
  State<LoginSignupScreen> createState() => _LoginSignupScreenState();
}

class _LoginSignupScreenState extends State<LoginSignupScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLogin = true;
  bool obscurePassword = true;

  @override
  void dispose() {
    // Why: Dispose controllers when the screen unmounts to avoid memory leaks.
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Why: Validates input fields and delegates auth logic to AuthController.
  void _submit() {
    final appState = AppStateScope.of(context);
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showMessage('Please fill in email and password.');
      return;
    }

    String? error;
    if (isLogin) {
      error = appState.auth.loginCustomer(
        emailOrPhone: email,
        password: password,
      );
    } else {
      final name = nameController.text.trim();
      final phone = phoneController.text.trim();
      if (name.isEmpty || phone.isEmpty) {
        _showMessage('Please enter your name and phone number.');
        return;
      }
      error = appState.auth.signupCustomer(
        name: name,
        email: email,
        phone: phone,
        password: password,
      );
    }

    if (error != null) {
      _showMessage(error);
      return;
    }

    // Why: Replace auth route with Home so pressing Back doesn't return to login.
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Why: Brand icon and title establish Queen's identity immediately.
                const Icon(
                  Icons.shopping_bag_rounded,
                  size: 72,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(height: 12),
                const Text(
                  AppConstants.appName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isLogin ? 'Welcome Back!' : 'Create Your Account',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 28),

                // Why: Collects full name and phone only during Sign Up to keep Login fast.
                if (!isLogin) ...[
                  TextField(
                    controller: nameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      prefixIcon: Icon(Icons.phone_outlined),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],

                // Why: Shared email/password inputs for both Login and Sign Up modes.
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'priya@queen.com',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: passwordController,
                  obscureText: obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // Why: Primary action button adapts label to the selected auth mode.
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: Text(isLogin ? 'Login' : 'Sign Up'),
                ),
                const SizedBox(height: 8),

                // Why: Demo hint helps evaluators test login immediately offline.
                const Text(
                  'Demo: priya@queen.com / password123',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                ),
                const SizedBox(height: 8),

                // Why: Toggle lets users switch between Login and Sign Up in place.
                TextButton(
                  onPressed: () {
                    setState(() {
                      isLogin = !isLogin;
                    });
                  },
                  child: Text(
                    isLogin
                        ? "Don't have an account? Sign Up"
                        : 'Already have an account? Login',
                  ),
                ),

                // Why: Dedicated link opens the separate Admin Login flow.
                TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.adminLogin);
                  },
                  icon: const Icon(Icons.admin_panel_settings_outlined, size: 18),
                  label: const Text('Login as Admin'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
