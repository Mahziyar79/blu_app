import 'package:blu_app/config/routes/app_route_names.dart';
import 'package:blu_app/res/colors.dart';
import 'package:blu_app/res/text_style.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    
      appBar: AppBar(
        automaticallyImplyLeading: false,
          backgroundColor: AppColors.darkMainBg,
          title: Text('سرویس', style: LightAppTextStyle.whiteTitle),
        actions: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Icon(Icons.arrow_right_alt_sharp, color: AppColors.mainBg),
          ),
          ],
        ),
      body: Column(
        children: [
          Text('Service Page'),
          ElevatedButton(
            onPressed: () {
              context.pushNamed(AppRouteNames.home);
            },
            child: Text('go to home Page'),
          ),
        ],
      ),
    );
  }
}