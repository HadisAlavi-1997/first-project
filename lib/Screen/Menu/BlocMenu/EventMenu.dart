// abstract class EventMenu {}
//
// class ShowEventMenu extends EventMenu {
//   final bool isHovered; // وضعیت منو
//   ShowEventMenu({required this.isHovered});
// }
// class ShowIconEvent extends EventMenu {
//   final bool isHomeActive;
//   final bool isSearchActive;
//   final bool isBookActive;
//   final bool isArticleActive;
//
//   ShowIconEvent({
//     required this.isHomeActive,
//     required this.isSearchActive,
//     required this.isBookActive,
//     required this.isArticleActive,
//   });
// }

// BlocEvent
abstract class EventMenu {}

class ShowEventMenu extends EventMenu {
  final bool isHovered;
  ShowEventMenu({required this.isHovered});
}

class ShowIconEvent extends EventMenu {
  final bool isHomeActive;
  final bool isSearchActive;
  final bool isBookActive;
  final bool isArticleActive;

  ShowIconEvent({
    required this.isHomeActive,
    required this.isSearchActive,
    required this.isBookActive,
    required this.isArticleActive,
  });
}

//در اینجا، برای تغییر وضعیت آیکون‌ها، از یک رویداد عمومی استفاده می‌کنیم که می‌تواند نام آیکون را دریافت کند. مثلاً وقتی روی آیکون خانه کلیک می‌شود، این رویداد را ارسال می‌کنیم.