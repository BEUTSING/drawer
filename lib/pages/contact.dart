import 'package:flutter/material.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("EXEMPLE CONTACT",
      style: TextStyle(color: Colors.purple,fontSize: 30,fontWeight: FontWeight.bold),
      ),
      backgroundColor: const Color.fromARGB(255, 91, 90, 90),
      centerTitle: true,
      ),

      body: Column(
        
        children: [  
          Container(
            child: Center(
          child: Text("Page de contact",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,
          color: const Color.fromARGB(255, 8, 92, 156),),
        
          ),
          
        ),
          ),       //
          SizedBox(height: 20,),
          Divider(),
         Expanded(child: Corps()),
         ],
         
        
      ),

    );
  }
}
class Corps extends StatefulWidget {
  const Corps({super.key});

  @override
  State<Corps> createState() => _CorpsState();
}

class _CorpsState extends State<Corps> {
  var corpsState=0;
   void incrementation(){
    setState(() {
      corpsState++;
    });
   }
   void decrementation(){
    setState(() {
      corpsState--;
    });
   }
  @override
  Widget build(BuildContext context) {
    return  Stack(// permet de superposer des widgets
        
        //  Première couche : le texte au centre
      children: [
        Center(
          child: Text(
            "on passe a: $corpsState si vous appuyez sur + ou -",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 202, 21, 21),
            ),
          ),
        ),

        // Deuxième couche : les boutons positionnés en bas à droite
        Positioned(
          bottom: 20,
          right: 20,
          child: Row(
            children: [
              FloatingActionButton(
                onPressed: incrementation,
                child: Icon(Icons.add),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: decrementation,
                child: Icon(Icons.remove),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
    