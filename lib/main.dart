import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Game',
      home: MainApp(),
    ),
  );
}


class MainApp extends StatefulWidget {

  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double size = 0;

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size.height/2;
    return Scaffold(
      
      body: Column(
        children: [
          Container(
            height: size,
            width: double.infinity,
            color: const Color.fromARGB(255, 43, 43, 243),
            child: Center(
              child: MaterialButton(
                color: Colors.white,
                shape: CircleBorder(),
                height: 150,
                minWidth: 150,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GamePage())
                  );
                },
                child: Text("START",style: TextStyle(fontSize: 17),),
              ),
            ),
          ),
          Container(
            height: size,
            width: double.infinity,
            color: Colors.purple,
            child: Center(
              child: MaterialButton(
                color: Colors.white,
                shape: CircleBorder(),
                height: 150,
                minWidth: 150,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GamePage())
                  );
                },
                child: Text("START",style: TextStyle(fontSize: 20),),
              ),
            ),
          )
        ],
      )
    );
  }
}

class GamePage extends StatefulWidget {
   const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  double blueHeight = 0;
  double redHeight = 0;

  bool init = false;
  
  int playerAScore = 0;
  int playerBScore = 0;

  @override
  Widget build(BuildContext context) {

    if(init == false){
      blueHeight = MediaQuery.of(context).size.height/2;
      redHeight = MediaQuery.of(context).size.height/2;

      init = true;
    }

    return Scaffold(
        body: Column(
          children: [
            MaterialButton(
              onPressed: (){
                setState(() {
                  blueHeight = blueHeight + 30;
                  redHeight = redHeight - 30;
                  playerAScore = playerAScore + 5;
                });

                double winHeight = MediaQuery.of(context).size.height - 60;

                if(blueHeight > winHeight){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(score: playerAScore, player: "A")));
                }
              },
              padding: EdgeInsets.zero,
              child: Container(
                padding: EdgeInsets.all(10),
                color: const Color.fromARGB(255, 43, 43, 243),
                height: blueHeight,
                width: double.infinity,
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    Expanded(child: Text("Player A", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),)),
                    Text(playerAScore.toString(), style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
                  ],
                ),
              ),
            ),
            MaterialButton(
              padding: EdgeInsets.zero,
              onPressed: (){
                setState(() {
                  blueHeight = blueHeight - 30;
                  redHeight = redHeight + 30;
                  playerBScore = playerBScore + 5;

                  double winHeight = MediaQuery.of(context).size.height - 60;

                  if(redHeight > winHeight){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(score: playerBScore, player: "B"))); 
                  }
                });
              },
              child: Container(
                padding: EdgeInsets.all(10),
                color: Colors.purple,
                height: redHeight,
                width: double.infinity,
                alignment: Alignment.bottomLeft,
                child: Row(
                  children: [
                    Expanded(child: Text("Player B", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),)),
                    Text(playerBScore.toString(), style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
  }
}

// ignore: must_be_immutable
class ResultPage extends StatelessWidget {
  int score;
  String player;

  ResultPage({super.key, required this.score, required this.player});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:player == "A"? const Color.fromARGB(255, 43, 43, 243) : Colors.purple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [ 
            Text(score.toString(), style: TextStyle(color: Colors.black, fontSize: 60, fontWeight: FontWeight.bold)),
            Text(player=="A" ? "PLAYER A WON" : "PLAYER B WON", style: TextStyle(color: Colors.black, fontSize: 35, fontWeight: FontWeight.bold,fontStyle: FontStyle.italic),),
            MaterialButton(
              onPressed:(){
                Navigator.pop(context);
                Navigator.pop(context);
              },
              color: Colors.orangeAccent,
              child: Text("Restart Game"),
            ),
          ],
        ),
      ),
    );
  }
}