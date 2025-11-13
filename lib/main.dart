import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Atelier 4 - StatefulWidget"),
              Text("La valeur du compteur est : $compteur"),
              SizedBox(height: 20),

              // --- LES 3 ICONBUTTON (version finale) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur--;
                      });
                    },
                    icon: Icon(Icons.remove),
                    iconSize: 40,
                    color: Colors.red,
                  ),

                  SizedBox(width: 10),

                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur = 0;
                      });
                    },
                    icon: Icon(Icons.refresh),
                    iconSize: 40,
                    color: Colors.blue,
                  ),

                  SizedBox(width: 10),

                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur++;
                      });
                    },
                    icon: Icon(Icons.add),
                    iconSize: 40,
                    color: Colors.green,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
