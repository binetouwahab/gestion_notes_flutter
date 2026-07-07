import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/note.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {

  TextEditingController title = TextEditingController();
  TextEditingController content = TextEditingController();


  void saveNote() {

    showDialog(

      context: context,

      builder: (_) => AlertDialog(

        backgroundColor: Colors.white,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        title: const Text(
          "Confirmation",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),

        content: const Text(
          "Voulez-vous enregistrer cette note ?",
        ),


        actions: [


          TextButton(

            child: const Text(
              "Non",
              style: TextStyle(
                color: Colors.red,
              ),
            ),

            onPressed: () =>
                Navigator.pop(context),

          ),



          ElevatedButton(

            style: ElevatedButton.styleFrom(

              backgroundColor: Colors.blue,

              shape: RoundedRectangleBorder(

                borderRadius:
                BorderRadius.circular(10),

              ),

            ),


            child: const Text(
              "Oui",
              style: TextStyle(
                color: Colors.white,
              ),
            ),


            onPressed: () async {


              await DatabaseHelper.instance.insertNote(

                Note(

                  title: title.text,

                  content: content.text,

                ),

              );


              Navigator.pop(context);

              Navigator.pop(context);


            },

          )

        ],

      ),

    );

  }



  @override
  Widget build(BuildContext context) {


    return Scaffold(

      extendBodyBehindAppBar: true,


      appBar: AppBar(

        title: const Text(
          "Ajouter une Note",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.transparent,

        elevation: 0,


        iconTheme: const IconThemeData(
          color: Colors.white,
        ),

      ),



      body: Container(


        width: double.infinity,

        height: double.infinity,


        decoration: const BoxDecoration(

          gradient: LinearGradient(

            colors: [

              Color(0xff1565C0),

              Color(0xff0D47A1),

            ],

            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

          ),

        ),



        child: Center(


          child: SingleChildScrollView(


            padding: const EdgeInsets.all(25),


            child: Column(


              children: [



                // LOGO CENTRE

                Container(

                  width: 130,

                  height: 130,


                  padding: const EdgeInsets.all(15),


                  decoration: BoxDecoration(

                    color: Colors.white,

                    shape: BoxShape.circle,


                    boxShadow: [

                      BoxShadow(

                        color: Colors.black26,

                        blurRadius: 10,

                        offset: Offset(0,5),

                      )

                    ],

                  ),



                  child: Image.asset(

                    "assets/images/logo.png",

                    fit: BoxFit.contain,

                  ),

                ),



                const SizedBox(height: 25),



                const Text(

                  "Nouvelle Note",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 28,

                    fontWeight: FontWeight.bold,

                  ),

                ),



                const SizedBox(height: 30),




                Container(


                  padding: const EdgeInsets.all(20),


                  decoration: BoxDecoration(


                    color: Colors.white,


                    borderRadius:
                    BorderRadius.circular(25),



                    boxShadow: [

                      BoxShadow(

                        color: Colors.black26,

                        blurRadius: 15,

                        offset: Offset(0,8),

                      )

                    ],


                  ),



                  child: Column(


                    children: [



                      TextField(

                        controller: title,


                        decoration: InputDecoration(

                          labelText: "Titre",

                          prefixIcon:
                          Icon(Icons.title,
                          color: Colors.blue),


                          border: OutlineInputBorder(

                            borderRadius:
                            BorderRadius.circular(15),

                          ),

                        ),

                      ),



                      const SizedBox(height: 20),




                      TextField(

                        controller: content,


                        maxLines: 5,


                        decoration: InputDecoration(

                          labelText: "Contenu",

                          prefixIcon:
                          Icon(Icons.note,
                          color: Colors.blue),


                          border: OutlineInputBorder(

                            borderRadius:
                            BorderRadius.circular(15),

                          ),

                        ),

                      ),




                      const SizedBox(height: 30),





                      SizedBox(


                        width: double.infinity,

                        height: 50,



                        child: ElevatedButton(


                          onPressed: saveNote,



                          style: ElevatedButton.styleFrom(


                            backgroundColor:
                            Color(0xff1565C0),



                            shape:
                            RoundedRectangleBorder(

                              borderRadius:
                              BorderRadius.circular(15),

                            ),


                          ),




                          child: const Text(

                            "Enregistrer",

                            style: TextStyle(

                              color: Colors.white,

                              fontSize: 18,

                              fontWeight: FontWeight.bold,

                            ),

                          ),


                        ),


                      )


                    ],

                  ),


                )


              ],

            ),


          ),


        ),


      ),


    );

  }

}