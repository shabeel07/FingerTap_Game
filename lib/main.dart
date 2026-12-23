import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(home: Mainpage()));
}

class Mainpage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("First Page.."),
        backgroundColor: Colors.yellow,
      ),
      body: Center(
        child: MaterialButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Secondpage("Hello", "World"),
              ),
            );
          },
          color: Colors.blue,
          child: Text("Second page.."),
        ),
      ),
    );
  }
}

class Secondpage extends StatefulWidget {
  String label = "";
  String label2 = "";

  Secondpage(this.label, this.label2);

  @override
  State<Secondpage> createState() => _SecondpageState();
}

class _SecondpageState extends State<Secondpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Page.."), backgroundColor: Colors.red),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.label),
            Text(widget.label2),
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Move to 1st Page"),
              color: Colors.blueGrey,
            ),
          ],
        ),
      ),
    );
  }
}
