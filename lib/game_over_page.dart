import 'package:flutter/material.dart';
import 'rankings_page.dart';

class GameOverPage extends StatelessWidget {
  // одна строка: картинка, количество, очки
  Widget item(String image, String count, String score) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset('assets/images/$image', width: 60),
        Text(count, style: TextStyle(fontSize: 24)),
        Text(score, style: TextStyle(fontSize: 24)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(30),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Game over',
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
            item('baguette_box.png', 'x3', '+30'),
            item('macaron_box.png', 'x5', '+100'),
            item('puff_box.png', 'x1', '+30'),
            item('fishbone_box.png', 'x2', '-20'),
            item('bone_box.png', 'x1', '-25'),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('TIME', style: TextStyle(fontSize: 24)),
                Text('11:00', style: TextStyle(fontSize: 24)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('SCORE', style: TextStyle(fontSize: 24)),
                Text('115', style: TextStyle(fontSize: 24)),
              ],
            ),
            SizedBox(height: 20),
            GestureDetector(
  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RankingsPage())),
  child: Container(
    padding: EdgeInsets.all(14),
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage('assets/images/title_bg.png'),
        fit: BoxFit.fill,
      ),
    ),
    child: Text('- Next -', style: TextStyle(color: Colors.white, fontSize: 20)),
  ),
        ),
          ],
        ),
      ),
    );
  }
}