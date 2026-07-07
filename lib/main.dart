import 'package:Tutorial/Tutorial_material_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
  //here const is saying that widget  is a compile time constant no need to create multiple times so improves performance
}
//Types of Widgets :
//1.StatelessWidget=UI
//2.StatefulWidget=UI
//3.inheritedWidget

//top designs
//1.Material Design made by google
//2.Cupertino Design made by appl
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    //location of widget in widget tree
    return MaterialApp(
      home: TutorialMaterialPage(), //same reason for const
    );
  }
}
