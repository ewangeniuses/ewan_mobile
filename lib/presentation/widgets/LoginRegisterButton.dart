
import 'package:flutter/material.dart';

class LoginRigisterButton extends StatelessWidget {
  final String text;
  final GestureTapCallback? onPressed;

  const LoginRigisterButton({super.key
      , required this.text
      , required this.onPressed 
      });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.06,
        width: MediaQuery.of(context).size.width * 0.9,
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child:  Center(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white
            ),
          ),
        ),
      ),
    );
  }
}