import 'package:flutter/material.dart';
import 'game_page.dart';

String playerName = '';

class UsernamePage extends StatefulWidget {
  const UsernamePage({super.key});

  @override
  State<UsernamePage> createState() => _UsernamePageState();
}

class _UsernamePageState extends State<UsernamePage> {
  final name = TextEditingController();
  String? error;

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  void start( ) {
    if (name.text.trim().isEmpty) {
      setState(() => error = 'Please input your name');
      return;
    }
    playerName = name.text.trim();

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => GamePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'Player Name',
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: name,
              decoration: InputDecoration(
                hintText: 'Input your name',
                errorText: error,
                filled: true,
                fillColor: Colors.white,
                border: const OutlineInputBorder(),
              ),
            ),
            GestureDetector(
              onTap: start,
              child: Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/title_bg.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Text('- Game Start -',
                    style: TextStyle(color: Colors.white, fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
