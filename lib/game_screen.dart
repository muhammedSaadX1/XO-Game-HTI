import 'package:flutter/material.dart';
import 'package:xo_game_hti_sat/intro_screen.dart';
import 'package:xo_game_hti_sat/xo_button.dart';

class GameScreen extends StatefulWidget {
  GameScreen({super.key});

  static const String routeName = '/gameScreen';

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameScreenArguments arguments;
  late String turnOn;
  bool isXNow = true;
  int player1Score = 0;
  int player2Score = 0;
  List<String> boardState = ["", "", "", "", "", "", "", "", ""];
  int counter = 0;

  void onClick(int index) {
    if(boardState[index].isNotEmpty) return;
    if (counter.isEven) {
      boardState[index] = arguments.firstPlayer;

    } else {
      boardState[index] = arguments.secondPlayer;
    }

    if(checkWinner("x")){
      player1Score++;
      resetBoard();
    }else if(checkWinner("o")){
      player2Score ++;
      resetBoard();
    }else if(counter == 9){
      resetBoard();
    }
    counter++;
    isXNow = !isXNow;
    setState(() {});
  }

  bool checkWinner(String symbol) {
    for (int i = 0; i < 7; i += 3) {
      if (boardState[i] == symbol &&
          boardState[i + 1] == symbol &&
          boardState[i + 2] == symbol) {
        return true;
      }
    }
    for (int i = 0; i < 3; i++) {
      if (boardState[i] == symbol &&
          boardState[i + 3] == symbol &&
          boardState[i + 6] == symbol) {
        return true;
      }
    }
    if (boardState[0] == symbol &&
        boardState[4] == symbol &&
        boardState[8] == symbol) {
      return true;
    }
    if (boardState[2] == symbol &&
        boardState[4] == symbol &&
        boardState[6] == symbol) {
      return true;
    }

    return false;
  }

  void resetBoard(){
    boardState = ["", "", "", "", "", "", "", "", ""];
    counter = 0;
  }

  @override
  Widget build(BuildContext context) {

   arguments =  ModalRoute.of(context)?.settings.arguments as GameScreenArguments;
   turnOn = isXNow ? "Player ${arguments.firstPlayer} now" : "Player ${arguments.secondPlayer} now";
   return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF00D2FF), Color(0xFF3A7BD5)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(),
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      "Player1",
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                    Text(
                      "Score: $player1Score",
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "Player2",
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                    Text(
                      "Score: $player2Score",
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
            Text(turnOn, style: TextStyle(fontSize: 24, color: Colors.white),),
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 20),

                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                XoButton(
                                  symbol: boardState[0],
                                  index: 0,
                                  onClick: onClick,
                                ),
                                XoButton(
                                  symbol: boardState[1],
                                  index: 1,
                                  onClick: onClick,
                                ),
                                XoButton(
                                  symbol: boardState[2],
                                  index: 2,
                                  onClick: onClick,
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                XoButton(
                                  symbol: boardState[3],
                                  index: 3,
                                  onClick: onClick,
                                ),
                                XoButton(
                                  symbol: boardState[4],
                                  index: 4,
                                  onClick: onClick,
                                ),
                                XoButton(
                                  symbol: boardState[5],
                                  index: 5,
                                  onClick: onClick,
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                XoButton(
                                  symbol: boardState[6],
                                  index: 6,
                                  onClick: onClick,
                                ),
                                XoButton(
                                  symbol: boardState[7],
                                  index: 7,
                                  onClick: onClick,
                                ),
                                XoButton(
                                  symbol: boardState[8],
                                  index: 8,
                                  onClick: onClick,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        VerticalDivider(
                          indent: 20,
                          endIndent: 20,
                          color: Colors.black,
                          thickness: 1,
                        ),
                        VerticalDivider(
                          indent: 20,
                          endIndent: 20,
                          color: Colors.black,
                          thickness: 1,
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Divider(
                          indent: 14,
                          endIndent: 14,
                          color: Colors.black,
                          thickness: 1,
                        ),
                        Divider(
                          indent: 14,
                          endIndent: 14,
                          color: Colors.black,
                          thickness: 1,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
