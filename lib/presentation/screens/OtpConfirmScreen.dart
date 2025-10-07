import 'dart:async';
import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpConfirmScreen extends ConsumerStatefulWidget {
  final String phoneNumber;
  final String type;
  
  const OtpConfirmScreen({
    super.key,
    required this.phoneNumber,
    required this.type
  });

  @override
  ConsumerState<OtpConfirmScreen> createState() => _OtpConfirmScreenState();
}

class _OtpConfirmScreenState extends ConsumerState<OtpConfirmScreen>
    with TickerProviderStateMixin {
  final List<TextEditingController> _controllers =
      List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(6, (index) => FocusNode());

  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  int _remainingSeconds = 60;
  Timer? _timer;
  bool _canResend = false;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startTimer();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _slideController.forward();
    _fadeController.forward();
  }

  void _startTimer() {
    _remainingSeconds = 60;
    _canResend = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        setState(() => _canResend = true);
        timer.cancel();
      }
    });
  }

  Future<void> _resendCode() async {
    if (!_canResend) return;
    
    try {
      await ref.read(authProvider.notifier).sendOtpCode(widget.phoneNumber);
      
      if (!mounted) return;
      
      _startTimer();
      _showSnackBar('تم إرسال الرمز مرة أخرى', isError: false);
    } catch (e) {
      if (!mounted) return;
      _showSnackBar('فشل إرسال الرمز. حاول مرة أخرى', isError: true);
    }
  }

  Future<void> _verifyOtp() async {
    // Prevent multiple calls
    if (_isNavigating) return;
    
    final otp = _controllers.map((c) => c.text).join();
    
    if (otp.length != 6) {
      _showErrorDialog('يرجى إدخال الرمز كاملاً');
      return;
    }

    final authState = ref.read(authProvider);
    final userId = authState.valueOrNull?.id;
    
    if (userId == null) {
      _showErrorDialog('حدث خطأ. يرجى المحاولة مرة أخرى');
      return;
    }

    try {
      await ref.read(authProvider.notifier).verify(int.parse(otp), userId);
      
      if (!mounted || _isNavigating) return;
      
      // Check verification result
      final updatedState = ref.read(authProvider);
      final isVerified = updatedState.valueOrNull?.verified ?? false;
      
      if (isVerified) {
        _isNavigating = true;
        // Navigate directly to home on success
        print("----> isVerified --> ${updatedState.valueOrNull?.verified}");
        _navigateToHome();
      } else {
        _showErrorDialog('رمز التحقق غير صحيح');
      }
    } catch (e) {
      if (!mounted) return;
      _showErrorDialog(_getErrorMessage(e));
    }
  }

  String _getErrorMessage(dynamic error) {
    // Parse error and return user-friendly message
    final errorStr = error.toString().toLowerCase();
    
    if (errorStr.contains('network') || errorStr.contains('connection')) {
      return 'خطأ في الاتصال. تحقق من الإنترنت';
    } else if (errorStr.contains('invalid') || errorStr.contains('wrong')) {
      return 'رمز التحقق غير صحيح';
    } else if (errorStr.contains('expired')) {
      return 'انتهت صلاحية الرمز. أعد إرساله';
    } else if (errorStr.contains('timeout')) {
      return 'انتهت المهلة. حاول مرة أخرى';
    }
    
    return 'حدث خطأ. يرجى المحاولة مرة أخرى';
  }

  void _showSnackBar(String message, {required bool isError}) {
    if (!mounted) return;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: isError ? Colors.red : Theme.of(context).primaryColor,
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        action: isError
            ? SnackBarAction(
                label: 'إغلاق',
                textColor: Colors.white,
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                },
              )
            : null,
      ),
    );
  }

  void _showErrorDialog(String message) {
    if (!mounted) return;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red.shade700, size: 28),
            const SizedBox(width: 10),
            const Text('خطأ', style: TextStyle(fontSize: 20)),
          ],
        ),
        content: Text(
          message,
          style: const TextStyle(fontSize: 16, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'حسناً',
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToHome() {
    if (!mounted || _isNavigating) return;
    
    _isNavigating = true;
    
    // Clear all routes and go to home
    if(widget.type == 'reset'){
    Navigator.of(context).pushNamedAndRemoveUntil(
      '/edit-phone',
      (route) => false,
    );
    }else{

    Navigator.of(context).pushNamedAndRemoveUntil(
      '/home',
      (route) => false,
    );
    }
    
    // Alternative if not using named routes:
    // Navigator.of(context).pushAndRemoveUntil(
    //   MaterialPageRoute(builder: (context) => HomeScreen()),
    //   (route) => false,
    // );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _slideController.dispose();
    _fadeController.dispose();
    _pulseController.dispose();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Listen for auth state changes (only for error handling)
    ref.listen(authProvider, (previous, next) {
      // Don't react to state changes if already navigating
      if (!mounted || _isNavigating) return;
      
      next.whenOrNull(
        error: (error, stackTrace) {
          _showSnackBar(_getErrorMessage(error), isError: true);
        },
      );
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            _buildBackgroundCircles(theme),
            Column(
              children: [
                _buildBackButton(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            _buildIconAnimation(theme),
                            const SizedBox(height: 40),
                            _buildTitle(theme),
                            const SizedBox(height: 12),
                            _buildSubtitle(),
                            const SizedBox(height: 50),
                            _buildOtpFields(theme),
                            const SizedBox(height: 40),
                            _buildTimerOrResend(theme),
                            const SizedBox(height: 40),
                            _buildVerifyButton(theme),
                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundCircles(ThemeData theme) {
    return Stack(
      children: [
        Positioned(
          top: -50,
          right: -50,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Container(
                  width: 200 + (_pulseController.value * 20),
                  height: 200 + (_pulseController.value * 20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.primaryColor.withOpacity(0.1),
                  ),
                );
              },
            ),
          ),
        ),
        Positioned(
          bottom: -80,
          left: -80,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Container(
                  width: 250 + (_pulseController.value * 25),
                  height: 250 + (_pulseController.value * 25),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.primaryColor.withOpacity(0.08),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Align(
        alignment: Alignment.centerRight,
        child: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_forward_ios),
          style: IconButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
            padding: const EdgeInsets.all(12),
          ),
        ),
      ),
    );
  }

  Widget _buildIconAnimation(ThemeData theme) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.elasticOut,
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: theme.primaryColor.withOpacity(0.2),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Icon(
              Icons.lock_outline,
              size: 80,
              color: theme.primaryColor,
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle(ThemeData theme) {
    return Text(
      'التحقق من الرمز',
      style: theme.textTheme.headlineMedium!.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildSubtitle() {
    return Column(
      children: [
        Text(
          'تم إرسال رمز التحقق إلى',
          style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 4),
        Text(
          widget.phoneNumber,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildOtpFields(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(6, (index) => _buildOtpField(index, theme)),
    );
  }

  Widget _buildTimerOrResend(ThemeData theme) {
    if (!_canResend) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.access_time, size: 20, color: theme.primaryColor),
          const SizedBox(width: 8),
          Text(
            'إعادة إرسال الرمز خلال ',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          ),
          Text(
            '$_remainingSeconds ثانية',
            style: TextStyle(
              color: theme.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      );
    }

    return TextButton.icon(
      onPressed: _resendCode,
      icon: Icon(Icons.refresh, color: theme.primaryColor),
      label: Text(
        'إعادة إرسال الرمز',
        style: TextStyle(
          color: theme.primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildVerifyButton(ThemeData theme) {
    final authState = ref.watch(authProvider);
    final isLoading = authState.isLoading;
    final isVerified = authState.valueOrNull?.verified ?? false;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: (isLoading || isVerified) ? null : _verifyOtp,
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.primaryColor,
          disabledBackgroundColor: theme.primaryColor.withOpacity(0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          shadowColor: theme.primaryColor.withOpacity(0.4),
        ),
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
            : const Text(
                'تحقق',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _buildOtpField(int index, ThemeData theme) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + (index * 100)),
      curve: Curves.easeOutBack,
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            width: 50,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _controllers[index].text.isNotEmpty
                    ? theme.primaryColor
                    : Colors.grey.shade300,
                width: 2,
              ),
              boxShadow: _controllers[index].text.isNotEmpty
                  ? [
                      BoxShadow(
                        color: theme.primaryColor.withOpacity(0.3),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ]
                  : [],
            ),
            child: TextField(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
              decoration: const InputDecoration(
                counterText: '',
                border: InputBorder.none,
              ),
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (value) {
                setState(() {});
                
                if (value.isNotEmpty && index < 5) {
                  _focusNodes[index + 1].requestFocus();
                } else if (value.isEmpty && index > 0) {
                  _focusNodes[index - 1].requestFocus();
                }
                
                // Auto verify when all fields are filled
                if (index == 5 && value.isNotEmpty && !_isNavigating) {
                  final otp = _controllers.map((c) => c.text).join();
                  if (otp.length == 6) {
                    FocusScope.of(context).unfocus();
                    Future.delayed(const Duration(milliseconds: 300), _verifyOtp);
                  }
                }
              },
            ),
          ),
        );
      },
    );
  }
}