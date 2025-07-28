import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(MaterialApp(home: MainPage()));
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        Container(
            color: Colors.blueAccent,
            height: MediaQuery.of(context).size.height / 2,
            width: double.infinity,
            child: Center(
                child: MaterialButton(
              color: Colors.white,
              shape: CircleBorder(),
              height: 100,
              minWidth: 100,
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => GamePage()));
              },
              child: Text("start"),
            ))),
        Container(
            color: Colors.redAccent,
            height: MediaQuery.of(context).size.height / 2,
            width: double.infinity,
            child: Center(
                child: MaterialButton(
              color: Colors.white,
              
              shape: CircleBorder(),
              height: 100,
              minWidth: 100,
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => GamePage()));
              },
              child: Text("start"),
            )))
      ],
    ));
  }
}

class GamePage extends StatefulWidget {
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  double blueCardHeight = 0;
  double redCardHeight = 0;
  bool initialized = false;
  int blueScore = 0;
  int redScore = 0;
  String playerA = "Player A";
  String playerB = "Player B";
  @override
  Widget build(BuildContext context) {
    if (initialized == false) {
      blueCardHeight = MediaQuery.of(context).size.height / 2;
      redCardHeight = MediaQuery.of(context).size.height / 2;

      initialized = true;
    }

    return Scaffold(
        body: Column(
      children: [
        MaterialButton(
          onPressed: () {
            setState(() {
              blueCardHeight = blueCardHeight + 30;
              redCardHeight = redCardHeight - 30;
              blueScore = blueScore + 5;
            });

            double winningHeight = MediaQuery.of(context).size.height - 60;

            if (blueCardHeight > winningHeight) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ResultPage(blueScore, playerB)));
            }
          },
          padding: EdgeInsets.zero,
          child: Container(
              height: blueCardHeight,
              width: double.infinity,
              color: Colors.blueAccent,
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                      child: Text(
                    playerB,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  )),
                  Text(
                    blueScore.toString(),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              )),
        ),
        MaterialButton(
          onPressed: () {
            setState(() {
              redCardHeight = redCardHeight + 30;
              blueCardHeight = blueCardHeight - 30;
              redScore = redScore + 5;
            });

            double winningHeight = MediaQuery.of(context).size.height - 60;

            if (redCardHeight > winningHeight) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ResultPage(redScore, playerA)));
            }
          },
          padding: EdgeInsets.zero,
          child: Container(
              height: redCardHeight,
              width: double.infinity,
              color: Colors.redAccent,
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                      child: Text(
                    playerA,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  )),
                  Text(
                    redScore.toString(),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              )),
        )
      ],
    ));
  }
}

// ignore: must_be_immutable
class ResultPage extends StatelessWidget {
  int score = 0;
  String player = "";

  ResultPage(this.score, this.player);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor:
            player == "Player A" ? Colors.redAccent : Colors.blueAccent,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                score.toString(),
                style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
              ),
              Text(
                player,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 35),
              ),
              MaterialButton(
               
                onPressed: () {
                  //POP THE SCREEN
                  Navigator.pop(context);
                  Navigator.pop(context);

                  /*OR  Navigator.push(context,
                    MaterialPageRoute(builder: (context) => MainPage()));
              */
                },

                color: player== "Player A" ? Colors.redAccent : Colors.blueAccent,
                child: Text("restart game"),
                shape:OvalBorder(),
                height: 50,
                

              )
            ],
          ),
        ));
  }
}
