import 'package:flutter/material.dart';
import 'package:xo_game_hti_sat/game_screen.dart';
import 'package:xo_game_hti_sat/intro_screen.dart';

void main() {
  runApp(XOGame());
}

class XOGame extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        IntroScreen.routeName: (context) => IntroScreen(),
        GameScreen.routeName: (context) => GameScreen(),
      },
      initialRoute: IntroScreen.routeName,
    );
  }
}