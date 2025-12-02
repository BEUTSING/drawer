import 'package:flutter/material.dart';
import 'package:formationdrawer/pages/contact.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("EXEMPLE DRAWER"
                            ,style: TextStyle(fontSize: 28, 
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 67, 232, 38),),),
                                centerTitle: true,
                                ),
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 239, 212, 101),
        child: ListView(

          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("img/images.jpeg"),
              ),
              decoration: BoxDecoration(color: const Color.fromARGB(255, 69, 70, 71)),
              accountName: Text("beutsing jeanne"), 
              accountEmail: Text("beutsing@gmail.com"),
              
              ),
            // pour faire une liste deroulante
           ExpansionTile(title: Text("Profil"), leading: Icon(Icons.person),
           children: [
            ListTile(title: Text("Modifier ville"), leading: Icon(Icons.location_city),),
            ListTile(title: Text("Modifier password"), leading: Icon(Icons.password),),
           ],),
             ListTile(title: Text("Groupes"), // titre
                    leading: Icon(Icons.group),// icone a gauche
                    trailing:  PopupMenuButton(// sous menu
                                    icon: Icon(Icons.arrow_right),
                                        itemBuilder: (context) => [//constructeur
                                            PopupMenuItem(//1er element du sous menu
                                              child: Row(children: [Image.asset("img/earth.png",width: 35,height: 35,),Padding(
                                                padding: const EdgeInsets.all(10.0),
                                                child: Text("Groupes publics"),
                                              )],)),
                                            PopupMenuItem(//2eme element du sous menu
                                              child: Row(children: [Image.asset("img/privacy.png",width: 35, height: 35,),Padding(
                                                padding: const EdgeInsets.all(10.0),
                                                child: Text("Groupes privid"),
                                              )],)),             ],
             ),
             ),
              ListTile(title: Text("Contacts"), leading: Icon(Icons.phone),
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context) => Contact()),);
              },),
               ListTile(title: Text("Parametres"), leading: Icon(Icons.settings),), 
            Divider(),
            ListTile(title: Text("F.A.Q"), leading: Icon(Icons.question_answer),),   
            ListTile(title: Text("Aide"), leading: Icon(Icons.help),),
          ],

        ),
      ),
      //pour le mettre a droite, on fait endDrawer: Drawer(                          
                                );
      
}
}
