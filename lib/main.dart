import 'package:flutter/material.dart';
import 'Screen/Article/Article.dart';
import 'Screen/HomeScreeen/BlocHomeScreen/Home.dart';
import 'Screen/HomeScreeen/NavigationBar/Navigation.dart';
import 'Screen/ProfileScreen/Profile.dart';
import 'Screen/SearchScreen/SearchScreen.dart';
import 'gen/fonts.gen.dart';


void main() {
  runApp(

    MyApp(), // ریشه برنامه شما
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryTextColor = Color(0xff0D253C);
    const primaryColor = Color(0xff061e06);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textButtonTheme: TextButtonThemeData(
            style: ButtonStyle(
                textStyle: MaterialStateProperty.all(const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Avenir',
                )))),
        textTheme: const TextTheme(
          labelMedium: TextStyle(
              fontFamily: 'Avenir',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xff376AED)),
          headlineSmall: TextStyle(
              fontFamily: 'Avenir', color: primaryTextColor, fontSize: 18),
          headlineMedium: TextStyle(
              fontFamily: 'Avenir',
              fontWeight: FontWeight.bold,
              color: primaryTextColor,
              fontSize: 20),
          titleLarge: TextStyle(
              fontFamily: 'Avenir',
              color: primaryTextColor,

              fontWeight: FontWeight.w700),
          titleSmall: TextStyle(
            fontFamily: 'Avenir',
            color: primaryColor,
          ),
          titleMedium: TextStyle(
            fontFamily:'Avenir',
            color: primaryTextColor,
            fontWeight: FontWeight.w800,
          ),
          bodySmall: TextStyle(
              fontFamily: FontFamily.avenir,
              fontWeight: FontWeight.w500,
              color: Color(0xff7B8BB2),
              fontSize: 8),
        ),
        colorScheme: const ColorScheme.light(
            background: Color(0xffFBFCFF),
            surface: Colors.white,
            primary: primaryColor,
            onBackground: primaryTextColor),
        appBarTheme: const AppBarTheme(
          titleSpacing: 32, // Distance from the left page
          color: Colors.white,
          foregroundColor: primaryTextColor,
        ),
        useMaterial3: true,
      ),
      home:const MyHome(),
    );
  }
}
class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        // اگر عرض صفحه کمتر از 1024 باشد، از MainScreen استفاده کنید
        // در غیر این صورت از HomeScreen استفاده کنید
        return width <900 ? const MainScreen() : const HomeScreen();
      },
    );
  }
}
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

const int homeIndex = 0;
const int articleIndex = 1;
const int searchIndex = 2;
const int menuIndex = 3;
const double bottomNavigationHeight = 65;

class _MainScreenState extends State<MainScreen> {
  int selectedScreenIndex = homeIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        body: Stack(
            children: [
              Positioned.fill(
                bottom:bottomNavigationHeight ,
                child: IndexedStack(
                  index: selectedScreenIndex,
                  children: const [
                    HomeScreen(),
                    ArticleScreen(),
                    SearchScreen(),
                    ProfileScreen()
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Navigation(selectedIndex: selectedScreenIndex, onSelectedTap: (int index) {
                  setState(() {
                    selectedScreenIndex=index;
                  });
                },),)
            ]

        ));
  }
}
// if (width < 600) {
// // گوشی موبایل
// } else if (width >= 600 && width < 900) {
// // تبلت
// } else if (width >= 900) {
// // دسکتاپ
// }