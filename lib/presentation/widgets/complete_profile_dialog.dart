import 'package:flutter/material.dart';

/// Reusable Complete Profile Dialog
/// Shows a professional dialog prompting users to complete their profile
class CompleteProfileDialog extends StatelessWidget {
  final String title;
  final String message;
  final List<RequirementItem> requirements;
  final VoidCallback onComplete;
  final VoidCallback? onDismiss;
  final String completeButtonText;
  final String dismissButtonText;
  final bool barrierDismissible;

  const CompleteProfileDialog({
    super.key,
    this.title = 'أكمل ملفك الشخصي',
    this.message = 'يجب إكمال ملفك الشخصي للوصول إلى هذه الميزة',
    required this.requirements,
    required this.onComplete,
    this.onDismiss,
    this.completeButtonText = 'إكمال الملف الشخصي',
    this.dismissButtonText = 'لاحقاً',
    this.barrierDismissible = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        contentPadding: EdgeInsets.zero,
        content: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(theme),
              _buildContent(theme),
              _buildActions(context, theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.primaryColor,
            theme.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_outline,
              size: 48,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildContent(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          ...requirements.map((req) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildRequirementItem(req, theme),
              )),
        ],
      ),
    );
  }

  Widget _buildRequirementItem(RequirementItem item, ThemeData theme) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            item.icon,
            size: 20,
            color: theme.primaryColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            item.text,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Icon(
          Icons.chevron_left,
          size: 20,
          color: Colors.grey[400],
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                onComplete();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                completeButtonText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () {
                Navigator.pop(context);
                onDismiss?.call();
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[600],
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                dismissButtonText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Static method to show the dialog easily
  static Future<void> show(
    BuildContext context, {
    String? title,
    String? message,
    List<RequirementItem>? requirements,
    required VoidCallback onComplete,
    VoidCallback? onDismiss,
    String? completeButtonText,
    String? dismissButtonText,
    bool barrierDismissible = false,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => CompleteProfileDialog(
        title: title ?? 'أكمل ملفك الشخصي',
        message: message ?? 'يجب إكمال ملفك الشخصي للوصول إلى هذه الميزة',
        requirements: requirements ??
            [
              RequirementItem(
                icon: Icons.badge_outlined,
                text: 'اختر دورك (معلم أو طالب)',
              ),
              RequirementItem(
                icon: Icons.info_outline,
                text: 'أضف معلوماتك الأساسية',
              ),
              RequirementItem(
                icon: Icons.verified_user_outlined,
                text: 'أكمل التحقق من الحساب',
              ),
            ],
        onComplete: onComplete,
        onDismiss: onDismiss,
        completeButtonText: completeButtonText ?? 'إكمال الملف الشخصي',
        dismissButtonText: dismissButtonText ?? 'لاحقاً',
        barrierDismissible: barrierDismissible,
      ),
    );
  }
}

/// Model for requirement items in the dialog
class RequirementItem {
  final IconData icon;
  final String text;

  RequirementItem({
    required this.icon,
    required this.text,
  });
}

// ============================================================
// USAGE EXAMPLES
// ============================================================

/* 
// Example 1: Using the static show method (Recommended - Simplest)
CompleteProfileDialog.show(
  context,
  onComplete: () {
    Navigator.pushNamed(context, '/complete-profile');
  },
  onDismiss: () {
    print('User dismissed dialog');
  },
);

// Example 2: With custom requirements
CompleteProfileDialog.show(
  context,
  title: 'أكمل بياناتك',
  message: 'للوصول إلى الدروس، يجب إكمال معلومات حسابك',
  requirements: [
    RequirementItem(
      icon: Icons.email_outlined,
      text: 'تأكيد البريد الإلكتروني',
    ),
    RequirementItem(
      icon: Icons.phone_outlined,
      text: 'إضافة رقم الهاتف',
    ),
    RequirementItem(
      icon: Icons.photo_camera_outlined,
      text: 'رفع صورة شخصية',
    ),
  ],
  onComplete: () {
    Navigator.pushNamed(context, '/profile-setup');
  },
  completeButtonText: 'إكمال الآن',
  dismissButtonText: 'إلغاء',
);

// Example 3: Your specific use case
onViewAll: () {
  if (user!.role_id != 2 && user!.role_id != 1) {
    CompleteProfileDialog.show(
      context,
      onComplete: () {
        Navigator.pushNamed(context, '/complete-profile');
      },
    );
  } else {
    Navigator.pushNamed(context, "/lessons");
  }
}

// Example 4: Using the widget directly with showDialog
onTap: () {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => CompleteProfileDialog(
      title: 'تحديث الملف الشخصي',
      message: 'هذه الميزة متاحة فقط للمستخدمين المسجلين كاملاً',
      requirements: [
        RequirementItem(
          icon: Icons.school,
          text: 'اختر مستواك التعليمي',
        ),
        RequirementItem(
          icon: Icons.location_on,
          text: 'أضف موقعك',
        ),
      ],
      onComplete: () {
        Navigator.pushNamed(context, '/update-profile');
      },
      onDismiss: () {
        // Optional dismiss handler
        print('Dialog dismissed');
      },
    ),
  );
}

// Example 5: Multiple conditions check
void navigateToFeature() {
  if (!user.isEmailVerified) {
    CompleteProfileDialog.show(
      context,
      title: 'تأكيد البريد الإلكتروني',
      message: 'يجب تأكيد بريدك الإلكتروني للمتابعة',
      requirements: [
        RequirementItem(
          icon: Icons.mark_email_read_outlined,
          text: 'افتح البريد الإلكتروني',
        ),
        RequirementItem(
          icon: Icons.link,
          text: 'اضغط على رابط التأكيد',
        ),
      ],
      onComplete: () {
        // Send verification email
        sendVerificationEmail();
      },
    );
  } else if (user.role_id == null) {
    CompleteProfileDialog.show(
      context,
      onComplete: () {
        Navigator.pushNamed(context, '/select-role');
      },
    );
  } else {
    Navigator.pushNamed(context, '/feature');
  }
}

// Example 6: With different button texts
CompleteProfileDialog.show(
  context,
  title: 'اشتراك مطلوب',
  message: 'هذه الميزة متاحة للمشتركين فقط',
  requirements: [
    RequirementItem(
      icon: Icons.workspace_premium,
      text: 'اشترك في الخطة المميزة',
    ),
    RequirementItem(
      icon: Icons.featured_play_list,
      text: 'احصل على مميزات حصرية',
    ),
  ],
  onComplete: () {
    Navigator.pushNamed(context, '/subscription');
  },
  completeButtonText: 'اشترك الآن',
  dismissButtonText: 'العودة',
  barrierDismissible: true,
);
*/