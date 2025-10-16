import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Menu/Menu.dart';
import '../BasicPage.dart';
import 'BlocHome.dart';
import 'EventsHome.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final width =MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: themeData.colorScheme.surface,
        body: BlocProvider<BlocHome>(
          create: (BuildContext context) =>
          BlocHome()..add(StartHome()), // ارسال رویداد آغاز
          child:   width > 1024 ?Stack(
            children: [
              BasicPage(),
              Positioned(
                  top: 0,
                  left: 0,
                  right: 0,

                  child: HoverMenu())
            ],
          ):

          const BasicPage()


        ));
  }

}