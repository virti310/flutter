import 'package:flutter/material.dart';
import 'package:flutterlist/Appscaffold.dart';
import 'package:flutterlist/listviewdemo.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return App_scaffold(
      mychildren: Column(
        children: [
          Text("home page"),
          TextButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (builder) {
              return Listviewdemo();
            }));
          }, child: Text("view list")),
          TextButton(onPressed: (){
            Navigator.push(context,MaterialPageRoute(builder: (BuildContext context) {
             return App_scaffold(mychildren: Text("about us page"),);
            }));
          }, child: Text("About us"))
        ],
      ),
    );
  }
}