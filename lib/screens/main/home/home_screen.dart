import 'package:blu_app/res/colors.dart';
import 'package:blu_app/res/dimens.dart';
import 'package:blu_app/res/text_style.dart';
import 'package:blu_app/utils/extention.dart';
import 'package:blu_app/widgets/persian_text.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final bgHeight = h * 0.65;

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.transparent,
        centerTitle: true,
        title: Text('خانه', style: LightAppTextStyle.whiteTitle),
        leadingWidth: 104,
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {},
              color: AppColors.white,
            ),
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {},
              color: AppColors.white,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.alarm),
            onPressed: () {},
            color: AppColors.white,
          ),
          IconButton(
            icon: const Icon(Icons.question_mark),
            onPressed: () {},
            color: AppColors.white,
          ),
        ],
      ),

      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: bgHeight,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF0D47A1), Color(0xFF42A5F5)],
                ),
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: bgHeight,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: PersianText(
                        '${603123.seperateWithComma} ریال',
                        style: LightAppTextStyle.whiteTitle.copyWith(
                          fontSize: 28,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.remove_red_eye_outlined),
                          color: AppColors.white,
                        ),
                        Text('موجودی', style: LightAppTextStyle.whiteTitle),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.arrow_downward_outlined),
                          color: AppColors.white,
                        ),
                      ],
                    ),
                    AppDimens.medium.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.add,
                                size: 40,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            AppDimens.small.height,
                            Text(
                              'شارژ حساب',
                              style: LightAppTextStyle.whiteTitle,
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(43, 255, 255, 255),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.donut_large,
                                size: 40,
                                color: AppColors.white,
                              ),
                            ),
                            AppDimens.small.height,
                            Text('باکس', style: LightAppTextStyle.whiteTitle),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(43, 255, 255, 255),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.chat_rounded,
                                size: 40,
                                color: AppColors.white,
                              ),
                            ),
                            AppDimens.small.height,
                            Text(
                              'گزارش مالی',
                              style: LightAppTextStyle.whiteTitle,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          DraggableScrollableSheet(
            initialChildSize: 0.47,
            minChildSize: 0.47,
            maxChildSize: 0.85,
            snapSizes: const [0.47, 0.85],
            snap: true,
            builder: (context, scrollController) {
              return SafeArea(
                top: false,
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 16,
                        color: Colors.black26,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      Container(
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                          itemCount: 10,
                          itemBuilder: (_, i) => Card(
                            child: ListTile(
                              title: Text(
                                'آیتم شماره ${i + 1}',
                                style: LightAppTextStyle.title,
                              ),
                              subtitle: const Text(
                                'توضیحات آیتم',
                                style: LightAppTextStyle.caption,
                              ),
                              leading: const Icon(Icons.watch),
                              trailing: const Icon(Icons.chevron_right),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
