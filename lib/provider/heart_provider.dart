
import 'package:flutter/cupertino.dart';

class HeartProvider with ChangeNotifier {


  final   List<bool> hearts =List.generate(15,(_) => false);
  final Map<int,bool> trueHeart = {};

  void toggle(int index){

    if(hearts[index]){
       trueHeart.removeWhere((key,value)=> key == index);
    }else{
      trueHeart[index] = true;
    }
    hearts[index] = !hearts[index];


    notifyListeners();



  }

  List<bool> get myHearts => hearts;


}