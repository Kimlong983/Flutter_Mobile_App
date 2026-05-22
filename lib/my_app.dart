import 'package:flutter/material.dart';
import 'package:flutter_mobile_application/demo_columns_widget.dart';
import 'package:flutter_mobile_application/demo_pratise.dart';
import 'package:flutter_mobile_application/demo_row_widget.dart';
import 'package:flutter_mobile_application/grid_view_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text("Home Dashboard",
            style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w700),),
        ),
        body: GridViewScreen()
      ),
    );
  }
}
