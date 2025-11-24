import 'package:flutter/material.dart';

import 'home.dart';
import 'movie.dart';
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {

  const MyApp({Key? key}) : super(key: key);

  @override

  Widget build(BuildContext context) {

    return  MaterialApp(

        title: 'CSCI410',

        debugShowCheckedModeBanner: false,

        home: Home()

    );

  }

}