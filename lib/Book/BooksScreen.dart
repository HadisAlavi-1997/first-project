import 'package:flutter/material.dart';
import 'databook.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  int numberIndex = 0; // ذخیره ایندکس انتخاب‌شده
  final Books = bookList;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    if (width > 360) {}
    return Scaffold(
        body: Stack(children: [
      Positioned(
        top: 0, // بالای صفحه
        left: width > 900 ? 400 : 0,
        right: width > 900 ? 400 : 0,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Image.asset(
            Books[numberIndex].image,
            fit: BoxFit.cover,
            width: double.infinity, // عرض تصویر به اندازه صفحه
            height: 400, // تعیین ارتفاع ثابت برای تصویر
          ),
        ),
      ),

      // محتوای دیگر صفحه
      Positioned(
        top: 420, // پایین‌تر از تصویر
        left: width > 1024 ? 200 : 0,
        right: width > 1024 ? 200 : 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildContainers(
                    width, themeData, "Liks", Books[numberIndex].liks),
                SizedBox(width: 10),
                _buildContainers(width, themeData, "Inventory",
                    Books[numberIndex].inventory),
                SizedBox(width: 10),
                _buildContainers(
                    width, themeData, "Pric", Books[numberIndex].price),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 0, 15),
              child: Text(
                Books[numberIndex].name,
                style: width > 360
                    ? themeData.textTheme.titleLarge
                    : themeData.textTheme.titleMedium,
              ),
            ),
            Container(
              height: MediaQuery.of(context).size.height -
                  420, // فضای باقی‌مانده پس از تصویر
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 0, 100),
                  child: Column(children: [
                    ToggleTextWidget(
                      longText: Books[numberIndex].descriptions,
                      shortText: 'descriptionsBooks',
                      themeData: themeData,
                    ),
                    SizedBox(
                      height: 100,
                    )
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
      // اصلاح موقعیت‌دهی MyListView
      Positioned(
        left: width > 1024 ? 400 : 320,
        right: 0,
        top: 30, // تغییر موقعیت مناسب برای لیست
        child: Container(
          height: 250,
          //   مشخص کردن ارتفاع برای لیست بسیار مهم برای نمایش لیست است اگر نذاری لیست رو بهت نشون نمیده چون حدود لیست باید مشخص بشه
          child: MyListView(
            onTap: (index) {
              setState(() {
                numberIndex = index;
              });
            },
          ), // نمایش لیست
        ),
      ),
      // لیست
    ]));
  }

  // متد ساخت اپ‌بار
  AppBar _buildAppbar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      actions: [],
    );
  }

  // متد ساخت کانتینرهای اطلاعات
  Container _buildContainers(
      double width, ThemeData themeData, String title, int pric) {
    return Container(
      width: width > 500 ? 80 : 50,
      height: width > 500 ? 80 : 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: themeData.colorScheme.primary,
        boxShadow: [
          BoxShadow(
              blurRadius: 30,
              color: themeData.colorScheme.onBackground.withOpacity(0.8)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: width > 500 ? 14 : 10,
                fontWeight: FontWeight.bold,
                color: themeData.colorScheme.onPrimary),
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            pric.toString(),
            style: themeData.textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.w200,
                color: themeData.colorScheme.onPrimary,
                fontSize: width > 500 ? 12 : 8),
          ),
        ],
      ),
    );
  }
}

///////////////////////////////////////////////////ToggleTextWidget////////////////////////////////////////////////////////
class ToggleTextWidget extends StatefulWidget {
  const ToggleTextWidget({
    super.key,
    required this.longText,
    required this.shortText,
    required this.themeData,
  });

  final String longText;
  final String shortText;
  final ThemeData themeData;

  @override
  _ToggleTextWidgetState createState() => _ToggleTextWidgetState();
}

class _ToggleTextWidgetState extends State<ToggleTextWidget> {
  bool _isExpanded = false; // متغیر وضعیت برای نمایش متن طولانی یا کوتاه

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded; // وضعیت را تغییر می‌دهیم
            });
          },
          child: AnimatedCrossFade(
            duration: Duration(milliseconds: 300),
            firstChild: Text(
              widget.shortText,
              style: TextStyle(color: Colors.black, fontSize: 16),
              overflow: TextOverflow
                  .ellipsis, // متن را در حالت غیر expanded برش می‌دهد
            ),
            secondChild: Text(
              widget.longText, // متن طولانی
              style: widget.themeData.textTheme.bodyLarge,
              overflow: TextOverflow.visible, // متن تماماً نمایش داده می‌شود
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
          ),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////MyListView/////////////////////////////////////////////////////
class MyListView extends StatefulWidget {
  final Function(int) onTap; // ارسال ایندکس از طریق onTap
  const MyListView({required this.onTap});

  @override
  State<MyListView> createState() => _MyListViewState();
}

class _MyListViewState extends State<MyListView> {
  @override
  Widget build(BuildContext context) {
    final Books = bookList;
    return ListView.builder(
      itemCount: 13, // تعداد آیتم‌ها
      itemBuilder: (context, index) {
        double width = (index % 2 == 0) ? 80 : 70;
        double height = (index % 2 == 0) ? 80 : 70;
        return InkWell(
          onTap: () {
            widget.onTap(index);
          },
          child: Center(
            // این به لیست کمک می‌کند که آیتم‌ها را در وسط صفحه بچیند
            child: Container(
              decoration: BoxDecoration(
                  color: (index % 2 == 0) ? Colors.white : Colors.orange,
                  borderRadius: BorderRadius.circular(12)),
              width: width,
              // عرض هر آیتم
              height: height,
              margin: EdgeInsets.symmetric(vertical: 5),
              // فاصله عمودی بین آیتم‌ها

              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      Books[index].image,
                      fit: BoxFit.cover,
                      // تصویر را طوری کشیده می‌کند که کانتینر را کاملاً پوشش دهد
                      width: double.infinity,
                      // عرض تصویر را برابر عرض کانتینر می‌کند
                      height: double
                          .infinity, // ارتفاع تصویر را برابر ارتفاع کانتینر می‌کند
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
