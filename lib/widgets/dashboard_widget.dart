import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shopsmart_admin_ar/widgets/title_text.dart';

import '../services/assets_manager.dart';

class DashboardButtonWidget extends StatelessWidget {
  const DashboardButtonWidget(
      {super.key,
      required this.title,
      required this.imagePath,
      required this.onPressed});
  final String title;
  final String imagePath;
  final Function onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPressed();
      },
      child: Card(
        color: Colors.grey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 100,
              height: 100,
            ),
            const SizedBox(
              height: 10,
            ),
            TitlesTextWidget(label: title),
          ],
        ),
      ),
    );
  }
}
