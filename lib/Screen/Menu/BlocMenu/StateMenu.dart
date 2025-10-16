// abstract class StateMenu{}
// class InitialStateMenu extends StateMenu {
//  late final bool touchMenu;
//  InitialStateMenu({required this.touchMenu});
//
// }
//
// ///////////////////////////////////////////////////////////////////////
// class ShowIconState extends StateMenu{
//  final bool showIconHome;
//  final bool showIconSearch;
//  final bool showIconBook;
//  final bool showIconArticle;
//
//  ShowIconState({
//  required this.showIconHome,
//  required this.showIconSearch,
//  required this.showIconBook,
//  required this.showIconArticle,});
// }
// class HoverMenuState extends StateMenu {
//  final bool isHovered;
//  HoverMenuState({required this.isHovered});
// }


// class HoverMenuState extends StateMenu {
//  final bool isHovered; // وضعیت ورود موس به منو
//  HoverMenuState({required this.isHovered});
// }
//
// class ShowIconState extends StateMenu {
//
//  final bool showIconHome;
//  final bool showIconSearch;
//  final bool showIconBook;
//  final bool showIconArticle;
//
//  ShowIconState({
//  required this.showIconHome,
//  required this.showIconSearch,
//  required this.showIconBook,
//  required this.showIconArticle,
//  });
//  }
abstract class StateMenu {}

class InitialStateMenu extends StateMenu {
 final bool touchMenu;
 InitialStateMenu({required this.touchMenu});
}

class ShowIconState extends StateMenu {
 final bool showIconHome;
 final bool showIconSearch;
 final bool showIconBook;
 final bool showIconArticle;

 ShowIconState({
  required this.showIconHome,
  required this.showIconSearch,
  required this.showIconBook,
  required this.showIconArticle,
 });
}

class HoverMenuState extends StateMenu {
 final bool isHovered;
 HoverMenuState({required this.isHovered});
}
