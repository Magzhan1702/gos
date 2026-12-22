import 'package:flutter/material.dart';
import 'username_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    body:Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: 
        AssetImage('assets/images/bg.jpg'),
        fit:BoxFit.cover,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text('FRENCH DESSERT COLLECTOR', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold,color:Colors.orange),
          textAlign: TextAlign.center,),
          Image.asset('assets/images/player.png', height: 200,),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_)=> UsernamePage())),
            child: Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                image: DecorationImage(image: 
                AssetImage('assets/images/title_bg.png'),
                fit:BoxFit.fill,
                ),
              ),
              child:Text('Game Start', style: TextStyle(fontSize:20, color:Colors.white),)
            ),
          )
        ],
      )
      
    )
  );
  }
}
