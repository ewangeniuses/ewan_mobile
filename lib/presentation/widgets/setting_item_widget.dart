import 'package:flutter/material.dart';

class SettingItemWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onPressed;
  const SettingItemWidget({super.key,
  required this.title,
  required this.icon,
  this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 5),
            child: Row(children: [
               Icon(icon, color:  Colors.grey,size: 20,),
              const SizedBox(width: 5,),
               TextButton(
                
                onPressed: onPressed, 
              child: Text(title,

              style: TextStyle(
                color: Colors.blueGrey,
                fontSize: 18,
              ),
              ))
            ],),
          );
  }
}