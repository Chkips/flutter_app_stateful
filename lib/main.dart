import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0; // variable du compteur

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
              SizedBox(height: 20), // petit espace entre le texte et les boutons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur--;
                      });
                    },
                    child: Text("-"),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur = 0;
                      });
                    },
                    child: Text("Reset"),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur++;
                      });
                    },
                    child: Text("+"),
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
