import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';
import 'package:scalex_rfid_scanner/core/constants/app_strings.dart';
import 'package:scalex_rfid_scanner/shared/widgets/app_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  String? _emailError;
  String? _passwordError;
  String? _loginError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateInputs() {
    setState(() {
      // Email validation
      if (_emailController.text.isEmpty) {
        _emailError = LoginStrings.validationEmailRequired;
      } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(_emailController.text)) {
        _emailError = 'Please enter a valid email address';
      } else {
        _emailError = null;
      }

      // Password validation
      if (_passwordController.text.isEmpty) {
        _passwordError = LoginStrings.validationPasswordRequired;
      } else if (_passwordController.text.length < 8) {
        _passwordError = 'Password must be at least 8 characters';
      } else {
        _passwordError = null;
      }
    });
  }

  Future<void> _handleLogin() async {
    _validateInputs();

    if (_emailError != null || _passwordError != null) {
      return;
    }

    setState(() {
      _isLoading = true;
      _loginError = null;
    });

    try {
      // TODO: Replace with actual API call
      // Example: final response = await authService.login(_emailController.text, _passwordController.text);
      await Future.delayed(const Duration(seconds: 2));

      // TODO: Handle API response
      // Simulate different scenarios for now:
      // 1. Success - navigate to home
      // 2. Invalid credentials - show error
      // 3. Unregistered email - show error
      
      // Mock response handling (replace with actual API response)
      final mockSuccess = true; // Change this based on API response
      
      if (mockSuccess) {
        if (mounted) {
          Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
        }
      } else {
        // Handle error cases from API
        setState(() {
          _loginError = 'Invalid email or password'; // Or 'Email not registered'
          _isLoading = false;
        });
      }
    } catch (e) {
      // Handle network or other errors
      setState(() {
        _loginError = 'Login failed. Please try again.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 32),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.3,
                child: SvgPicture.asset(
                  'assets/logo.svg',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 80),
              // Login header - centered
              const Text(
                LoginStrings.title,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 48),
              // Email input
              AppTextField(
                controller: _emailController,
                hintText: LoginStrings.placeholderEmail,
                label: LoginStrings.emailLabel,
                errorText: _emailError,
                enabled: !_isLoading,
              ),
              const SizedBox(height: 16),
              // Password input
              AppTextField(
                controller: _passwordController,
                hintText: LoginStrings.placeholderPassword,
                label: LoginStrings.passwordLabel,
                obscureText: !_isPasswordVisible,
                errorText: _passwordError,
                enabled: !_isLoading,
                suffixIcon: IconButton(
                  icon: SvgPicture.asset(
                    'assets/login_eye.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      _isPasswordVisible ? AppColors.mainWhite : AppColors.mainPlaceholder,
                      BlendMode.srcIn,
                    ),
                  ),
                  onPressed: _isLoading ? null : () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
              const SizedBox(height: 16),
              // Error message
              if (_loginError != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    _loginError!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    backgroundColor: AppColors.mainWhite,
                    foregroundColor: AppColors.mainBlack,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.mainBlack),
                          ),
                        )
                      : const Text(LoginStrings.loginButton),
                ),
              ),
              const SizedBox(height: 16),
              const Text(LoginStrings.or),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    side: const BorderSide(color: AppColors.mainWhite),
                    backgroundColor: AppColors.mainBlack,
                    foregroundColor: AppColors.mainWhite,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/login_google_logo.svg',
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(width: 12),
                      const Text(LoginStrings.loginWithGoogleButton),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                LoginStrings.forgotPassword,
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.mainWhite,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}