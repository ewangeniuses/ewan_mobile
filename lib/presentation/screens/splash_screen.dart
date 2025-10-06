import 'package:ewan_mobile_app/data/models/user_model.dart';
import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  final storage = const FlutterSecureStorage();
  bool _hasError = false;
  String _errorMessage = '';
  bool _isRetrying = false;

  @override
  void initState() {
    super.initState();
    _checkAppState();
  }

  Future<void> _checkAppState() async {
    try {
      setState(() {
        _hasError = false;
        _errorMessage = '';
        _isRetrying = false;
      });

      // Show splash animation
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      // Check if onboarding done
      final onboardingDone = await storage.read(key: 'onboarding_done');
      if (onboardingDone != 'true') {
        _navigateToOnboarding();
        return;
      }

      // Check token
      final token = await storage.read(key: 'token');
      
      if (token != null && token.isNotEmpty) {
        print("tokkeeen is $token");
        await _authenticateWithToken(token);
      } else {
         print("no token $token");
        _navigateToLogin();
      }
    } catch (e) {
      _handleError(e);
    }
  }

  Future<void> _authenticateWithToken(String token) async {
    try {
      // Get user data
      await ref.read(authProvider.notifier).getUser(token);
      
      if (!mounted) return;

      // Check if user data loaded successfully
      final authState = ref.read(authProvider);
      
      if (authState.hasError) {
        // Token might be invalid or expired
        // await storage.delete(key: 'token');
        _navigateToLogin();
        return;
      }

      final user = authState.valueOrNull;
      if (user != null) {
        _navigateToHome();
      } else {
        // No user data, clear token and go to login
        // await storage.delete(key: 'token');
        _navigateToLogin();
      }
    } catch (e) {
      // Authentication failed, clear token
      // await storage.delete(key: 'token');
      _handleError(e);
    }
  }

  void _handleError(dynamic error) {
    if (!mounted) return;

    final errorStr = error.toString().toLowerCase();
    String message;

    if (errorStr.contains('socket') || 
        errorStr.contains('network') || 
        errorStr.contains('connection')) {
      message = 'خطأ في الاتصال بالإنترنت';
    } else if (errorStr.contains('timeout')) {
      message = 'انتهت مهلة الاتصال';
    } else if (errorStr.contains('unauthorized') || 
               errorStr.contains('401')) {
      message = 'انتهت صلاحية الجلسة';
      // Clear token and go to login
      storage.delete(key: 'token');
      _navigateToLogin();
      return;
    } else {
      message = 'حدث خطأ غير متوقع';
    }

    setState(() {
      _hasError = true;
      _errorMessage = message;
    });
  }

  void _retry() {
    setState(() => _isRetrying = true);
    _checkAppState();
  }

  void _navigateToOnboarding() {
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/onboarding');
  }

  void _navigateToLogin() {
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _navigateToHome() {
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      '/home',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: _hasError ? _buildErrorView() : _buildSplashView(),
        ),
      ),
    );
  }

  Widget _buildSplashView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Logo
      
      
        
        // Loading indicator
        if (_isRetrying)
          Column(
            children: [
                SvgPicture.asset(
          "assets/images/1.svg",
          height: 200,
        ),
              
            ],
          )
        else
           Column(
            children: [
                SvgPicture.asset(
          "assets/images/1.svg",
          height: 200,
        ),
              
            ],
          )
      ],
    );
  }

  Widget _buildErrorView() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Error icon
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.error_outline,
              size: 80,
              color: Colors.red.shade700,
            ),
          ),
          const SizedBox(height: 30),

          // Error title
          const Text(
            'حدث خطأ',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),

          // Error message
          Text(
            _errorMessage,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          // Retry button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _retry,
              icon: const Icon(Icons.refresh, color: Colors.white),
              label: const Text(
                'إعادة المحاولة',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Go to login button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _navigateToLogin,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                side: BorderSide(
                  color: Theme.of(context).primaryColor,
                  width: 2,
                ),
              ),
              child: Text(
                'الذهاب لتسجيل الدخول',
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}