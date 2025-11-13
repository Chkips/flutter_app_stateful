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
  double degre = 0; // Étape 5 : variable du slider

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Titre
              Text("Atelier 4 - StatefulWidget"),

              // Valeur du compteur
              Text("La valeur du compteur est : $compteur"),
              SizedBox(height: 20),

              // --- ICON BUTTONS (Étape 4) ---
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
                  ),
                ],
              ),

              SizedBox(height: 30),

              // --- SLIDER (Étape 5) ---
              Text("Merci de choisir le degré de rotation"),
              Slider(
                value: degre,
                min: 0,
                max: 360,
                onChanged: (value) {
                  setState(() {
                    degre = value;
                  });
                },
              ),
              Text("Le degré choisi est ${degre.toStringAsFixed(0)}°"),
            ],
          ),
        ),
      ),
    );
  }
}
