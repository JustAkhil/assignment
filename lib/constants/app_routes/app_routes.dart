import 'package:assignment/ui/home_page.dart';
import 'package:flutter/cupertino.dart';
import '../../ui/detail_page.dart';

class AppRoutes{
  static final homePage="/home_page";
  static final detailPage="/detail_wallpaper_page";
  static Map<String,WidgetBuilder>routes()=>{
    homePage:(_)=>HomePage(),
    detailPage:(_)=>DetailPage()
  };
}