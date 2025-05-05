
import 'package:favourite_app/provider/heart_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TrueHeartScreen extends StatelessWidget {
  const TrueHeartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(

      ),

      body: Consumer<HeartProvider>(builder: (context,value,child){
        final List<int> trueHeartKeys = value.trueHeart.keys.toList();

        return ListView.builder(
            itemCount: value.trueHeart.length,

            itemBuilder: (context,index){
              final int key = trueHeartKeys[index];

          return ListTile(
            title: Text("Item ${key.toString()}"),
            trailing: IconButton(
              onPressed: () {

                value.toggle(trueHeartKeys[index]);
              },
              icon: Icon(CupertinoIcons.heart_fill)
            ),
          );
        });
      }),
    );
  }
}
