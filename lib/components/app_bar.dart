import 'package:flutter/material.dart';
import 'package:news_app/models/colors.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  const MyAppBar({
    super.key,
  });

  @override
  AppBar build(BuildContext context) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: NewsColors.white,
      title: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Discover",
              style: TextStyle(
                color: NewsColors.blackText,
                fontSize: 32,
                fontWeight: FontWeight.bold
              ),
            ),

            Text(
              "News from all around the world",
              style: TextStyle(
                color: NewsColors.grayText,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}