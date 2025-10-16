

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../gen/assets.gen.dart';
import '../HomeScreeen/Post/postInformation.dart';
import '../Menu/Menu.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          // اگر صفحه بزرگتر از 1024 باشد، صفحه پروفایل و HoverMenu را با هم نمایش می‌دهیم
          return width > 1024
              ? Stack(
            children: [
              Profile(width: width, themeData: themeData),
              Positioned(
                top: 0,
                left: 0,
                child: HoverMenu(),
              ),
            ],
          )
              : Profile(width: width, themeData: themeData);
        },
      ),
    );
  }
}

class Profile extends StatelessWidget {
  const Profile({
    super.key,
    required this.width,
    required this.themeData,
  });

  final double width;
  final ThemeData themeData;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Container(

          width: (width > 330) ? 600 : width,
          height: 1000,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(children: [
              AppBar(
                title: const Text('Profile'),
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_horiz_rounded),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                ],
              ),


              Stack(
                // clipBehavior: Clip.none, // جلوگیری از برش محتویات
                  children: [
                    Container(
                      margin: EdgeInsets.fromLTRB(32, 0, 32, 64),
                      width: (width > 330) ? 600 * 0.8 : width * 0.8,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: themeData.colorScheme.surface,
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 20,
                              color: themeData.colorScheme.onSurface
                                  .withOpacity(0.1),
                            )
                          ]),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(32, 20, 32, 0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    margin:
                                    const EdgeInsets.fromLTRB(4, 0, 4, 0),
                                    height: 80,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(22),
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        colors: [
                                          CupertinoColors.systemBlue,
                                          Color(0xFF5CA9EF),
                                          Color(0xFFA9C6EF),
                                        ],
                                      ),
                                    ),
                                    child: Container(
                                      margin: EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Container(
                                        margin: const EdgeInsets.all(5),
                                        child: ClipRRect(
                                            borderRadius:
                                            BorderRadius.circular(15.0),
                                            child: Assets.images.stories.story1
                                                .image()),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 16,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text('@joidan',
                                          style: themeData.textTheme.bodySmall!
                                              .copyWith(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 15)),
                                      Text(
                                        'Richard Gervain',
                                        style: themeData.textTheme.bodyLarge!
                                            .copyWith(
                                            fontWeight: FontWeight.w600),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        'UX Designer',
                                        style: themeData.textTheme.titleSmall,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(38, 20, 32, 0),
                              child: Text(
                                'About me',
                                style: themeData.textTheme.titleLarge,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(38, 10, 32, 64),
                              child: Text(
                                  'Madison Blackstone is a director of user experience design, with experience managing global teams.',
                                  style: themeData.textTheme.bodySmall!
                                      .copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15)),
                            ),
                          ]),
                    ),
                    Positioned(
                        bottom: 32,
                        left: 96,
                        right: 96,
                        child: Container(
                          height: 32,
                          decoration: BoxDecoration(boxShadow: [
                            BoxShadow(
                                blurRadius: 30,
                                color: themeData.colorScheme.onBackground
                                    .withOpacity(0.8)),
                          ]),
                        )),
                    Positioned(
                        left: 64,
                        right: 64,
                        bottom: 32,
                        child: Container(
                          height: 68,
                          decoration: BoxDecoration(
                              color: themeData.colorScheme.primary,
                              borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: const Color(0xff2151CD),
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '52',
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: themeData
                                                .colorScheme.onPrimary),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        'Post',
                                        style: themeData.textTheme.bodyLarge!
                                            .copyWith(
                                          fontWeight: FontWeight.w200,
                                          color:
                                          themeData.colorScheme.onPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '250',
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color:
                                          themeData.colorScheme.onPrimary),
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      'Following',
                                      style: themeData.textTheme.bodyLarge!
                                          .copyWith(
                                        fontWeight: FontWeight.w200,
                                        color: themeData.colorScheme.onPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '4.5K',
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color:
                                          themeData.colorScheme.onPrimary),
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      'Followers',
                                      style: themeData.textTheme.bodyLarge!
                                          .copyWith(
                                        fontWeight: FontWeight.w200,
                                        color: themeData.colorScheme.onPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )),
                  ]),
              Posts(
                themeData: themeData,
                width: width,
                lable: 'MyPost',
                option: false,
              )
            ]),
          ),
        ),
      ),
    );
  }
}

