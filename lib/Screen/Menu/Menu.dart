import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../gen/assets.gen.dart';
import '../Auth/login.dart';
import '../HomeScreeen/BlocHomeScreen/Home.dart';
import '../ProfileScreen/Profile.dart';
import 'BlocMenu/BlocMenu.dart';
import 'BlocMenu/EventMenu.dart';
import 'BlocMenu/StateMenu.dart';
import 'BottomNavigationMenu.dart';


class HoverMenu extends StatefulWidget {
  @override
  _HoverMenuState createState() => _HoverMenuState();
}

class _HoverMenuState extends State<HoverMenu> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return BlocProvider(
      create: (BuildContext context) => BlocMenu(stateTouch: false),
      child: BlocConsumer<BlocMenu, StateMenu>(
        builder: (BuildContext context, state) {
          // بررسی وضعیت Hover (ورود موس)
          bool _isHovered = (state is HoverMenuState) && state.isHovered;

          // بررسی وضعیت آیکون‌ها
          // bool isActiveIconHome = (state is ShowIconState) ? state.showIconHome : false;
          // bool isActiveIconSearch = (state is ShowIconState) ? state.showIconSearch : false;
          // bool isActiveIconBook = (state is ShowIconState) ? state.showIconBook : false;
          // bool isActiveIconArticle = (state is ShowIconState) ? state.showIconArticle : false;
       bool isActiveIconHome =  false;

          return MouseRegion(
            onEnter: (_) {
              // وقتی موس وارد منو می‌شود، وضعیت isHovered به true تغییر می‌کند
              BlocProvider.of<BlocMenu>(context).add(ShowEventMenu(isHovered: true));
            },
            onExit: (_) {
              // وقتی موس از منو خارج می‌شود، وضعیت isHovered به false تغییر می‌کند
              BlocProvider.of<BlocMenu>(context).add(ShowEventMenu(isHovered: false));
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 300),
              width: width,
              height: _isHovered ? 120 : 50, // تغییر ارتفاع منو با انیمیشن
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Row(
                children: [
                  const Expanded(child: PopUpMenu()),
                  if (_isHovered)
                    Expanded(
                      child:BottomNavigationItemBar(iconFileName: 'homeOff.png',
                        activeIconFileName: 'homeActive.png', title: 'Home', onTap: () {
                               Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => const HomeScreen()));
                               isActiveIconHome=true;

                        }, isActive: isActiveIconHome,)
                      // InkWell(
                      //   onTap: () {
                      //     // تغییر وضعیت آیکون‌ها با کلیک
                      //     BlocProvider.of<BlocMenu>(context).add(ShowIconEvent(
                      //       isHomeActive: !isActiveIconHome,
                      //       isSearchActive: isActiveIconSearch,
                      //       isBookActive: isActiveIconBook,
                      //       isArticleActive: isActiveIconArticle,
                      //     ));
                      //     Navigator.of(context).push(MaterialPageRoute(
                      //         builder: (context) => const HomeScreen()));
                      //   },
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(45.0),
                      //     child: isActiveIconHome
                      //         ? Assets.icons.homeActive.image()
                      //         : Assets.icons.homeOff.image(),
                      //   ),
                      // ),
                    ),
                  if (_isHovered)
                    Expanded(
                      child:BottomNavigationItemBar(iconFileName: 'searchOff.png',
                  activeIconFileName: 'searchActive.png',
                  title: 'Home', onTap: () { Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const ProfileScreen())); }, isActive: false,),
                      // InkWell(
                      //   onTap: () {
                      //     setState(() {
                      //       isActiveIconSearch=true;
                      //     });
                      //     // تغییر وضعیت آیکون‌ها با کلیک
                      //     // BlocProvider.of<BlocMenu>(context).add(ShowIconEvent(
                      //     //   isHomeActive: isActiveIconHome,
                      //     //   isSearchActive: !isActiveIconSearch,
                      //     //   isBookActive: isActiveIconBook,
                      //     //   isArticleActive: isActiveIconArticle,
                      //     // ));
                      //
                      //     Navigator.of(context).push(MaterialPageRoute(
                      //         builder: (context) => const ProfileScreen()));
                      //   },
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(45.0),
                      //     child: isActiveIconSearch
                      //         ? Assets.icons.searchActive.image()
                      //         : Assets.icons.searchOff.image(),
                      //   ),
                      // ),
                    ),
                  if (_isHovered)
                    Expanded(
                      child: InkWell(
                        // onTap: () {
                        //
                        //   // تغییر وضعیت آیکون‌ها با کلیک
                        //   BlocProvider.of<BlocMenu>(context).add(ShowIconEvent(
                        //     isHomeActive: isActiveIconHome,
                        //     isSearchActive: isActiveIconSearch,
                        //     isBookActive: !isActiveIconBook,
                        //     isArticleActive: isActiveIconArticle,
                        //   ));
                        //   Navigator.of(context).push(MaterialPageRoute(
                        //       builder: (context) => const BooksScreen()));
                        // },
                        // child: Padding(
                        //   padding: const EdgeInsets.all(45.0),
                        //   child: isActiveIconBook
                        //       ? Assets.icons.bookopen.image()
                        //       : Assets.icons.book1.image(),
                        // ),
                      ),
                    ),
                  if (_isHovered)
                    Expanded(child:

   InkWell(
                        //onTap: () {
                        //   // تغییر وضعیت آیکون‌ها با کلیک
                        //   BlocProvider.of<BlocMenu>(context).add(ShowIconEvent(
                        //     isHomeActive: isActiveIconHome,
                        //     isSearchActive: isActiveIconSearch,
                        //     isBookActive: isActiveIconBook,
                        //     isArticleActive: !isActiveIconArticle,
                        //   ));
                        //   Navigator.of(context).push(MaterialPageRoute(
                        //       builder: (context) => const ArticleScreen()));
                        // },
                        // child: Padding(
                        //   padding: const EdgeInsets.all(45.0),
                        //   child: isActiveIconArticle
                        //       ? Assets.icons.articlesActive.image()
                        //       : Assets.icons.articleOff.image(),
                        // ),
                       //),
          ))
                ],



            ),
          )) ;
        },
        listener: (BuildContext context, StateMenu state) {},
      ),
    );
  }
}


//////////////////////////////////////////////////////////////////////////////////////////

class PopUpMenu extends StatefulWidget {
  const PopUpMenu({super.key});

  @override
  State<PopUpMenu> createState() => _PopUpMenuState();
}

class _PopUpMenuState extends State<PopUpMenu> {
  GlobalKey popUpButtonKey = GlobalKey();

  openPopUpItem() {
    GestureDetector? detector;

    // جستجو برای GestureDetector
    searchForGestureDetector(BuildContext element) {
      element.visitChildElements((element) {
        if (element.widget is GestureDetector) {
          detector = element.widget as GestureDetector;
        } else {
          searchForGestureDetector(element);
        }
      });
    }

    searchForGestureDetector(popUpButtonKey.currentContext!);
    detector!.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          InkWell(
            onHover: (value) {
              if (value) openPopUpItem();
            },
            onTap: () {},
            child: PopupMenuButton(
              key: popUpButtonKey,
              color: Color(0xFFFFFFFF),
              tooltip: '',
              position: PopupMenuPosition.under,
              child: Assets.icons.menuOff.image(width: 25, height: 25),
              itemBuilder: (BuildContext context) => <PopupMenuEntry>[
                PopupMenuItem(
                  child: ListTile(
                    title: InkWell(
                      onTap: () {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => const LoginResponsive()));
                      },
                      child: const Text(
                        'Login',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                ),
                const PopupMenuItem(
                  child: ListTile(
                    title: Text(
                      'Register',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
