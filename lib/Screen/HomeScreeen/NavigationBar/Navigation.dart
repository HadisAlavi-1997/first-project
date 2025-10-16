import 'package:flutter/material.dart';
import '../../../main.dart';

class Navigation extends StatelessWidget {
  final Function(int index) onSelectedTap;
    final int selectedIndex;

  const Navigation(
      {Key? key,
       required this.onSelectedTap,
        required this.selectedIndex
      })
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85, // تنظیم محدودیت اندازه
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: bottomNavigationHeight,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(color: Colors.white, boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  color: const Color(0xff9b8487).withOpacity(0.3),
                ),
              ]),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  BottomNavigationItem(
                      iconFileName: 'homeOff.png',
                      activeIconFileName: 'homeActive.png',
                      onTap: () {
                        onSelectedTap(homeIndex);
                      },
                        isActive: selectedIndex == homeIndex,
                      title: 'Home'),
                  BottomNavigationItem(
                      iconFileName: 'ArticleOff.png',
                      activeIconFileName: 'ArticlesActive.png',
                      onTap: () {
                        onSelectedTap(articleIndex);
                      },
                       isActive: selectedIndex == articleIndex,
                      title: 'Article'),
                  BottomNavigationItem(
                      iconFileName: 'searchOff.png',
                      activeIconFileName: 'SearchActive.png',
                      onTap: () {
                        onSelectedTap(searchIndex);
                      },
                        isActive: selectedIndex == searchIndex,
                      title: 'Search'),
                  BottomNavigationItem(
                      iconFileName: 'MenuOff.png',
                      activeIconFileName: 'MenuActive.png',
                      onTap: () {
                        onSelectedTap(menuIndex);
                      },
                       isActive: selectedIndex == menuIndex,
                      title: 'Menu'),
                ],
              ),
            ),
          ),
          Center(
            child: Container(
              width: 65,
              height: 85,
              alignment: Alignment.topCenter,
              child: Container(
                height: 65,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32.5),
                    color: const Color(0xff376AED),
                    border: Border.all(color: Colors.white, width: 4)),
                child: Image.asset('assets/icons/plus.png'),
              ),
            ),
          )
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////////////
class BottomNavigationItem extends StatelessWidget {
  final String iconFileName;
 final String activeIconFileName;
  final String title;
  final bool isActive;
   final Function() onTap;

  const BottomNavigationItem(
      {Key? key,
        required this.iconFileName,
        required this.activeIconFileName,
        required this.title,
        required this.onTap,
        required this.isActive})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);
    return Expanded( // استفاده از Expanded به جای Flexible
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icons/${isActive ? activeIconFileName : iconFileName}',
              width: 24,
              height: 24,
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              title,
              style: themeData.textTheme.bodySmall!.apply(
                  color: isActive
                      ? themeData.colorScheme.primary
                      : themeData.textTheme.bodySmall!.color),
            )
          ],
        ),
      ),
    );
  }
}
//////////////////////////////////////////////////////////////////
