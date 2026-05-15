
import 'package:flutter/material.dart';

class Styles{
  static ThemeData themeData(BuildContext context, bool isDarkTheme){
    return ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: isDarkTheme? Color(0xFF00001a):Colors.white,
        colorScheme: ThemeData().colorScheme.copyWith(
            secondary: isDarkTheme?Color(0xFF00001a):Color(0xff6D5EF7),
            brightness: isDarkTheme?Brightness.dark:Brightness.light
        ),
      cardColor: isDarkTheme?Color(0xFF00001a):Colors.white,
      canvasColor: isDarkTheme?Colors.black:Colors.grey[50],
      buttonTheme: Theme.of(context).buttonTheme.copyWith(
        colorScheme: isDarkTheme?ColorScheme.dark():ColorScheme.light()
      )
    );
  }
}