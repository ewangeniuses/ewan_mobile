

import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final Widget? leading_widget;
  const AppBarWidget({super.key, this.leading_widget});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
        backgroundColor:theme.primaryColor,
        foregroundColor: Colors.white,
        leadingWidth: MediaQuery.of(context).size.width * 0.2,
        leading:  leading_widget != null ? leading_widget : null,
        actions: [
          Text("EWAN", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
          Image.asset("assets/images/1.png", height: 100,),
        ],
      );
  }

   @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}