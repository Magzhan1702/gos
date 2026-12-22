import 'package:flutter/material.dart';
import 'username_page.dart';

class RankingsPage extends StatelessWidget {
  // одна строка таблицы
  Widget row(String rank, String name, String time, String score) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(rank, style: TextStyle(fontSize: 20)),
        Text(name, style: TextStyle(fontSize: 20)),
        Text(time, style: TextStyle(fontSize: 20)),
        Text(score, style: TextStyle(fontSize: 20)),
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
              'Rankings',
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            row('Rank', 'Name', 'Time', 'Score'),
            Divider(),
            row('2', playerName, '11:00', '115'),
            row('2', 'user02', '11:00', '115'),
            SizedBox(height: 30),
            GestureDetector(
  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => UsernamePage())),
  child: Container(
    padding: EdgeInsets.all(14),
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage('assets/images/title_bg.png'),
        fit: BoxFit.fill,
      ),
    ),
    child: Text('- Tap to retry -', style: TextStyle(color: Colors.white, fontSize: 20)),
  ),
        ),
          ],
        ),
      ),
    );
  }
}