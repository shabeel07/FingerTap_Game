import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(home: Mainapp()));
}

class Mainapp extends StatefulWidget {
  @override
  State<Mainapp> createState() => _MainappState();
}

class _MainappState extends State<Mainapp> {
  double blueScale = 1.0;
  double redScale = 1.0;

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
              child: AnimatedScale(
                scale: blueScale,
                duration: Duration(milliseconds: 150),

                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [BoxShadow(spreadRadius: 3, blurRadius: 20)],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),

                  child: MaterialButton(
                    onHighlightChanged: (pressed) {
                      setState(() {
                        blueScale = pressed ? 1.3 : 1.0;
                      });
                    },

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => gamepage()),
                      );
                    },
                    height: 125,
                    minWidth: 125,
                    shape: CircleBorder(),
                    child: Text(
                      "Start",
                      style: TextStyle(fontSize: 20, color: Colors.blueAccent),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Container(
            color: Colors.redAccent,
            height: MediaQuery.of(context).size.height / 2,
            width: double.infinity,

            child: Center(
              child: AnimatedScale(
                scale: redScale,
                duration: Duration(milliseconds: 150),

                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [BoxShadow(spreadRadius: 3, blurRadius: 20)],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),

                  child: MaterialButton(
                    onHighlightChanged: (pressed) {
                      setState(() {
                        redScale = pressed ? 1.3 : 1.0;
                      });
                    },

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => gamepage()),
                      );
                    },
                    height: 125,
                    minWidth: 125,
                    color: Colors.white,
                    shape: CircleBorder(),
                    child: Text(
                      "Start",
                      style: TextStyle(fontSize: 20, color: Colors.redAccent),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class gamepage extends StatefulWidget {
  @override
  State<gamepage> createState() => _gamepageState();
}

class _gamepageState extends State<gamepage> {
  double blueCardHeight = 0;
  double redCardHeight = 0;
  int blueScore = 0;
  int redScore = 0;

  bool initialized = false;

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
              double winningblue = MediaQuery.of(context).size.height - 75;
              if (blueCardHeight > winningblue) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => resultpage(blueScore, "a"),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,

            child: Container(
              color: Colors.blueAccent,
              height: blueCardHeight,
              width: double.infinity,
              padding: EdgeInsets.all(15),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Player Blue",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    blueScore.toString(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),

          MaterialButton(
            onPressed: () {
              setState(() {
                redCardHeight = redCardHeight + 30;
                blueCardHeight = blueCardHeight - 30;
                redScore = redScore + 5;
              });
              double winningred = MediaQuery.of(context).size.height - 75;
              if (redCardHeight > winningred) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => resultpage(redScore, "b"),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              color: Colors.redAccent,
              height: redCardHeight,
              width: double.infinity,
              padding: EdgeInsets.all(15),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Player Red",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    redScore.toString(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class resultpage extends StatelessWidget {
  int score = 0;
  String winner = "";

  resultpage(this.score, this.winner);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: winner == "a" ? Colors.blueAccent : Colors.redAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            Text(
              "Score : " + score.toString(),
              style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
            ),
            Text(
              winner == "a" ? "Player A wins" : "Player B wins",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              color: Colors.white,
              child: Text("Restart"),
            ),
          ],
        ),
      ),
    );
  }
}
