import 'package:flutter/material.dart';
import 'game_over_page.dart';
import 'home_page.dart';
import 'dart:async';

class GamePage extends StatefulWidget {
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  bool pause = false;
  int time = 30;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (pause) return;
      setState(() => time--);
      if (time <= 0) {
        timer?.cancel();
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => GameOverPage()));
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  double x = 150; // НОВОЕ: положение персонажа слева

  // диалог Yes / No
  void confirm(String text, Function onYes) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(text),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onYes();
            },
            child: Text('Yes'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // НОВОЕ: GestureDetector ловит движение пальца
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragUpdate: (d) {
          if (pause) return; // на паузе не двигаем
          setState(() {
            x += d.delta.dx; // сдвиг пальца
            double max = MediaQuery.of(context).size.width - 90;
            if (x < 0) x = 0; // левый край
            if (x > max) x = max; // правый край
          });
        },
        child: Stack(
          children: [
            // Фон игры на весь экран
            Positioned.fill(
              child: Image.asset(
                'assets/images/game_bg.jpg',
                fit: BoxFit.cover,
              ),
            ),

            // Нижний фон
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Image.asset(
                'assets/images/bottom_bg.png',
                width: double.infinity,
                fit: BoxFit.fitWidth,
              ),
            ),

            // падающие предметы (просто картинки)
            Positioned(
                top: 270,
                left: 30,
                child: Image.asset('assets/images/Baguette.png', width: 50)),
            Positioned(
                top: 260,
                left: 150,
                child: Image.asset('assets/images/puff.png', width: 50)),
            Positioned(
                top: 300,
                left: 280,
                child: Image.asset('assets/images/bone.png', width: 50)),
            Positioned(
                top: 430,
                left: 100,
                child: Image.asset('assets/images/fishbone.png', width: 50)),
            Positioned(
                top: 500,
                left: 250,
                child: Image.asset('assets/images/macaron.png', width: 50)),

            // персонаж (left теперь равен x)
            Positioned(
              bottom: 30,
              left: x, // НОВОЕ: было left: 150
              child: Image.asset('assets/images/player.png', width: 150),
            ),

            // счет, жизни, время
            Positioned(
              top: 40,
              left: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/title_bg.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Row(
                      children: [
                        Image.asset('assets/images/board.png', width: 25),
                        const Text(' 1000', style: TextStyle(fontSize: 22)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/title_bg.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Row(
                      children: [
                        Image.asset('assets/images/life.png', width: 25),
                        const Text(' x3', style: TextStyle(fontSize: 22)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    child: Text('Time : 00:${time.toString().padLeft(2, '0')}',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),

            // кнопка паузы
            Positioned(
              top: 40,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    pause = true;
                  });
                },
                child: Image.asset('assets/images/stop.png', width: 40),
              ),
            ),

            // ПАУЗА (показывается, только если pause == true)
            if (pause)
              Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black54,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Game pause',
                      style: TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),

                    // Continue
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          pause = false;
                        });
                      },
                      child: Image.asset('assets/images/play.png', width: 55),
                    ),
                    SizedBox(height: 20),

                    // Restart
                    GestureDetector(
                      onTap: () {
                        confirm(
                          'Whether to abandon the current progress and restart the game',
                          () {
                            setState(() {
                              pause = false;
                            });
                          },
                        );
                      },
                      child:
                          Image.asset('assets/images/restart.png', width: 55),
                    ),
                    SizedBox(height: 20),

                    // Quit
                    GestureDetector(
                      onTap: () {
                        confirm(
                          'Whether to abandon the current progress and quit the game',
                          () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => HomePage()),
                              (route) => false,
                            );
                          },
                        );
                      },
                      child: Image.asset('assets/images/out.png', width: 55),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
