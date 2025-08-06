import 'package:flutter/material.dart';
import 'package:xo_game_hti_sat/game_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  static const String routeName = '/introScreen';

  @override
  Widget build(BuildContext context) {
    DateTime dateTime = DateTime.now();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF00D2FF), Color(0xFF3A7BD5)],
        ),
        image: DecorationImage(
          image: AssetImage("assets/images/intro_screen_bg_image.png"),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              "Pick who goes first?",
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
              InkWell(
                onTap: () {
Navigator.pushNamed(context, GameScreen.routeName, arguments: GameScreenArguments(firstPlayer: "x", secondPlayer: "o") );
                },

                child: Card(

                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Image.asset("assets/images/x.png"),
                    )),
              ),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, GameScreen.routeName, arguments: GameScreenArguments(firstPlayer: "o", secondPlayer: "x"));
                    },

                    child: Card(

                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Image.asset("assets/images/o.png"),
                        )),
                  ),
            ]),
          ],
        ),
      ),
    );
  }
}


class GameScreenArguments{
  String firstPlayer;
  String secondPlayer;
  GameScreenArguments({required this.firstPlayer, required this.secondPlayer});
}
