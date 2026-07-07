import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/note.dart';


class EditNoteScreen extends StatefulWidget {

  final Note note;

  const EditNoteScreen({
    super.key,
    required this.note,
  });


  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();

}



class _EditNoteScreenState extends State<EditNoteScreen> {


  late TextEditingController title;
  late TextEditingController content;



  @override
  void initState() {

    super.initState();

    title = TextEditingController(
      text: widget.note.title,
    );

    content = TextEditingController(
      text: widget.note.content,
    );

  }



  void updateNote() async {


    await DatabaseHelper.instance.updateNote(

      Note(

        id: widget.note.id,

        title: title.text,

        content: content.text,

      ),

    );


    Navigator.pop(context);


  }




  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Modifier la note",
        ),

        backgroundColor: Colors.blue,

      ),



      body: Padding(

        padding: const EdgeInsets.all(20),


        child: Column(

          children: [


            TextField(

              controller: title,

              decoration: const InputDecoration(

                labelText: "Titre",

                border: OutlineInputBorder(),

              ),

            ),



            const SizedBox(height:20),



            TextField(

              controller: content,

              maxLines: 5,

              decoration: const InputDecoration(

                labelText: "Contenu",

                border: OutlineInputBorder(),

              ),

            ),



            const SizedBox(height:30),



            SizedBox(

              width: double.infinity,

              height: 50,


              child: ElevatedButton(

                onPressed: updateNote,


                child: const Text(
                  "Modifier",
                  style: TextStyle(
                    fontSize:18,
                  ),
                ),

              ),

            )


          ],

        ),

      ),

    );

  }

}