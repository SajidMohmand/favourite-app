import 'package:favourite_app/provider/heart_provider.dart';
import 'package:favourite_app/screen/true_heart_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favourite App"),
        actions: [
          IconButton(onPressed: (){

            Navigator.push(context, MaterialPageRoute(builder:(_)=> TrueHeartScreen()));
          }, icon: Icon(CupertinoIcons.heart))
        ],
      ),
      body: Consumer<HeartProvider>(builder: (context, value, child) {
        return ListView.builder(
          itemCount: value.hearts.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text("Item $index"),
              trailing: IconButton(
                onPressed: () {

                  value.toggle(index);
                },
                icon: value.hearts[index]
                    ? Icon(CupertinoIcons.heart_fill)
                    : Icon(CupertinoIcons.heart),
              ),
            );
          },
        );
      }),
    );
  }
}
