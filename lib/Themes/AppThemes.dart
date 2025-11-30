import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

var LightTheme = ThemeData(
  textTheme: TextTheme(
    bodyMedium: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontSize: 15,
        overflow: TextOverflow.ellipsis),
    bodyLarge: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w800,
        fontSize: 20,
        overflow: TextOverflow.ellipsis),
  ),
  primarySwatch: Colors.pink,
  useMaterial3: false,
  appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: Colors.pink),
      systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.red,
          systemNavigationBarColor: Colors.red,
          systemNavigationBarIconBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.light,
      ),
      color: Colors.white,
      titleTextStyle: TextStyle(
        fontFamily: "coffeeshop",
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
      centerTitle: true,
  ),
  scaffoldBackgroundColor: Colors.white,
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: Colors.red,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
  unselectedItemColor: Colors.grey,
  ),
);
var DarkTheme = ThemeData(
  primarySwatch: Colors.pink,
  useMaterial3: false,
  brightness: Brightness.dark, // good to explicitly set

  // This is the key part you're missing:
  inputDecorationTheme: const InputDecorationTheme(
    labelStyle: TextStyle(color: Colors.white70),
    hintStyle: TextStyle(color: Colors.white54),
    prefixStyle: TextStyle(color: Colors.white),
    suffixStyle: TextStyle(color: Colors.white),
    // Color of the text being typed
    floatingLabelStyle: TextStyle(color: Colors.red),

    // Border colors
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white38),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 2),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white38),
    ),
  ),

  // Optional: also override the default text selection color
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: Colors.red,
    selectionColor: Colors.pink,
    selectionHandleColor: Colors.red,
  ),

  textTheme: const TextTheme(
    bodyMedium: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w600,
      fontSize: 15,
      overflow: TextOverflow.ellipsis,
    ),
    bodyLarge: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w800,
      fontSize: 20,
      overflow: TextOverflow.ellipsis,
    ),
  ),

  appBarTheme: const AppBarTheme(
    iconTheme: IconThemeData(color: Colors.deepOrange),
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.red,
      statusBarIconBrightness: Brightness.light,
    ),
    color: Colors.black,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    ),
    centerTitle: true,
  ),

  scaffoldBackgroundColor: Colors.black38,
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    selectedItemColor: Colors.red,
    unselectedItemColor: Colors.grey,
    type: BottomNavigationBarType.fixed,
    backgroundColor: Colors.black38,
  ),
);
var defaultColor=Colors.pink;