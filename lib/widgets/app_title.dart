import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pokedex/constans/constans.dart';
import 'package:pokedex/constans/ui_helper.dart';

class AppTitle extends StatefulWidget {
  const AppTitle({super.key});

  @override
  State<AppTitle> createState() => _AppTitleState();
}

class _AppTitleState extends State<AppTitle> {
String pokeballImageUrl="images/pokeball.png";

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: UiHelper.getAppTitleWidgetHeight(),
      child: Stack(
        children: [
         Padding(
           padding: EdgeInsets.all(8.w),
           child: Align(
            alignment: Alignment.centerLeft, 
            child: Text(Constants.title, style: Constants.titleTextStyle(),)
            ),
         ),
          Align(
            alignment: Alignment.topRight,
            child: Image.asset(
              pokeballImageUrl,
              width:  ScreenUtil().orientation ==Orientation.portrait ? 0.2.sh : 0.2.sw,                     //100.w,
              fit: BoxFit.fitWidth,
              ),
          ),
        ],
      ),
    );
  }
}