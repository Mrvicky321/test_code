import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_code/home_provider.dart';
import 'package:test_code/home_screen.dart';
import 'package:test_code/theme_provider.dart';

void main(){
  runApp(
      MultiProvider(providers:
      [
      ChangeNotifierProvider(create: (context) => Homeprovider(),),
      ChangeNotifierProvider(create: (context) => ThemeProvider(),),
      ],
      child: MyApp(),));

}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);

    return  MaterialApp(

        debugShowCheckedModeBanner: false,
        theme:ThemeData(
          brightness: Brightness.light,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: AppBarTheme(backgroundColor: Colors.white),
          iconTheme: IconThemeData(color: Colors.black),
          textTheme: TextTheme(
            bodyLarge: TextStyle(color: Colors.black),
            bodySmall: TextStyle(color: Colors.black),
            titleLarge: TextStyle(color: Colors.black)
          ),
        ) ,

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.black,
        ),
        iconTheme: IconThemeData(color: Colors.white),
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodySmall: TextStyle(color: Colors.white),
          titleLarge: TextStyle(color: Colors.white),
        )
      ),
      home: HomeScreen(onToggleTheme: themeProvider.toggleTheme),
      themeMode:themeProvider.themeMode,
      );
    }
}