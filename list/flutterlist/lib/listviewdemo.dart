import 'package:flutter/material.dart';
import 'package:flutterlist/Appscaffold.dart';

class Listviewdemo extends StatefulWidget {
  const Listviewdemo({super.key});

  @override
  State<Listviewdemo> createState() => _ListviewdemoState();
}

class _ListviewdemoState extends State<Listviewdemo> {
  List<String> mylist = ["item1", "item2", "item3", "item4", "item5"];
  @override
  Widget build(BuildContext context) {
    return App_scaffold(mychildren: Column(
      children: [
        Align(alignment: Alignment.topCenter,child: Text("List View Demo")),
        Expanded(
          // child: ListView.builder(
          //   itemCount: mylist.length,
          //   itemBuilder: (context, index) {
          //     return ListTile(title: Text(mylist[index]),);
          //   },
          // ),
          child: ListView.separated(
            itemCount: mylist.length,
            itemBuilder: (context, index) {
              return ListTile(title: Text(mylist[index]),trailing: Icon(Icons.arrow_forward_ios),leading: CircleAvatar(backgroundColor: Color.fromRGBO(102, 176, 160, 1),child: Text(mylist[index].substring(0,1).toUpperCase()),),);
            },
            separatorBuilder: (context, index) {
              return Divider();
            },
          ),
        ),
      ],
    )
    );
  }
}