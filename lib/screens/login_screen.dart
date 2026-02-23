import 'package:flutter/material.dart';
import '../themes/app_theme.dart';
import '../widgets/paper_input.dart';
import '../widgets/paper_button.dart';
import '../widgets/paper_components.dart';
import '../utils/responsive_wrapper.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        // Navigate to main screen
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const MainScreen(),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final isSmallScreen = screenHeight < 700;
    
    return Scaffold(
      body: SafeArea(
        child: ResponsiveWrapper(
          maxWidth: 500,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveBreakpoints.getHorizontalPadding(context),
              vertical: 24,
            ),
            child: Column(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // App Logo/Title Section
                    Column(
                      children: [
                        Container(
                          width: isSmallScreen ? 60 : 80,
                          height: isSmallScreen ? 60 : 80,
                          decoration: BoxDecoration(
                            color: AppTheme.inkBlack,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.shadowGray.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.directions_bus,
                            color: AppTheme.paperWhite,
                            size: isSmallScreen ? 30 : 40,
                          ),
                        ),
                        SizedBox(height: isSmallScreen ? 16 : 24),
                        Text(
                          'BusTicket',
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontFamily: 'Georgia',
                            fontWeight: FontWeight.w700,
                            fontSize: isSmallScreen ? 28 : null,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your journey begins here',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppTheme.charcoalGray,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: isSmallScreen ? 24 : 48),

                    // Login Form
                    PaperContainer(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Sign In',
                              style: Theme.of(context).textTheme.headlineMedium,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: isSmallScreen ? 20 : 32),

                            // Email Input
                            PaperInput(
                              label: 'Email Address',
                              hint: 'Enter your email',
                              type: PaperInputType.email,
                              controller: _emailController,
                              validator: _validateEmail,
                              prefixIcon: Icons.email_outlined,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 20),

                            // Password Input
                            PaperInput(
                              label: 'Password',
                              hint: 'Enter your password',
                              type: PaperInputType.password,
                              controller: _passwordController,
                              validator: _validatePassword,
                              prefixIcon: Icons.lock_outline,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _login(),
                            ),
                            const SizedBox(height: 16),

                            // Forgot Password Link
                            Align(
                              alignment: Alignment.centerRight,
                              child: PaperButton(
                                text: 'Forgot Password?',
                                type: PaperButtonType.text,
                                onPressed: () {
                                  // Handle forgot password
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Forgot password feature coming soon!'),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Login Button
                            PaperButton(
                              text: 'Sign In',
                              type: PaperButtonType.primary,
                              onPressed: _isLoading ? null : _login,
                              isLoading: _isLoading,
                              width: double.infinity,
                            ),
                            const SizedBox(height: 16),

                            // Or Divider
                            Row(
                              children: [
                                const Expanded(child: PaperDivider()),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                    'OR',
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                                const Expanded(child: PaperDivider()),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Guest Access Button
                            PaperButton(
                              text: 'Continue as Guest',
                              type: PaperButtonType.outline,
                              onPressed: () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => const MainScreen(),
                                  ),
                                );
                              },
                              width: double.infinity,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Sign Up Link
                Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 4,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    PaperButton(
                      text: 'Sign Up',
                      type: PaperButtonType.text,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Sign up feature coming soon!'),
                          ),
                        );
                      },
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
}