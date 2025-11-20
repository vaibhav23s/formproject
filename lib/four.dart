
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Fourpage extends StatefulWidget{
  @override
  State<StatefulWidget> createState()=>FourDo();

}
class FourDo extends State<Fourpage>{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: Container(
       width: 200,
       height: 200,
       color: Colors.red,
     ),
   );
  }

}