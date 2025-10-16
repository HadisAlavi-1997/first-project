
import 'package:flutter_bloc/flutter_bloc.dart';
import 'EventMenu.dart';
import 'StateMenu.dart';

// کلاس BlocMenu
class BlocMenu extends Bloc<EventMenu, StateMenu> {
  BlocMenu({required bool stateTouch})
      : super(InitialStateMenu(touchMenu: stateTouch)) {

    // رویداد مربوط به ورود موس
    on<ShowEventMenu>((event, emit) {
      emit(HoverMenuState(isHovered: event.isHovered));  // وضعیت مربوط به منو
    });

    // رویداد مربوط به تغییر وضعیت آیکون‌ها
    on<ShowIconEvent>((event, emit) {
      emit(ShowIconState(
        showIconHome: event.isHomeActive,
        showIconSearch: event.isSearchActive,
        showIconBook: event.isBookActive,
        showIconArticle: event.isArticleActive,
      ));
    });
  }
}

// class BlocMenu extends Bloc<EventMenu,StateMenu>{
//   BlocMenu({required bool stateTouch}):super(InitialStateMenu(touchMenu: stateTouch)) {
//     on<ShowEventMenu>((event,emit){
//
//       emit(InitialStateMenu(touchMenu: event.isHovered ));
//     });
//     // رویداد مربوط به تغییر وضعیت آیکون‌ها
//     on<ShowIconEvent>((event, emit) {
//       debugPrint("Home Active: ${event.isHomeActive}");
//       debugPrint("Search Active: ${event.isSearchActive}");
//       debugPrint("Book Active: ${event.isBookActive}");
//       debugPrint("Article Active: ${event.isArticleActive}");
//       // برای هر آیکون یک وضعیت جداگانه ایجاد می‌کنیم
//       emit(ShowIconState(
//         showIconHome: event.isHomeActive,
//         showIconSearch: event.isSearchActive,
//         showIconBook: event.isBookActive,
//         showIconArticle: event.isArticleActive,
//       ));
//     });
//   }
// }
