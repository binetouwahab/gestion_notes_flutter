import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController userController = TextEditingController();
  TextEditingController passController = TextEditingController();

  void login() {

    if (userController.text == "admin" &&
        passController.text == "1234") {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Identifiants incorrects"),
        ),
      );

    }
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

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

            child: Padding(

              padding: const EdgeInsets.all(25),

              child: Column(

                mainAxisAlignment: MainAxisAlignment.center,

                children: [


                  // IMAGE SPLASH
                  Image.asset(
                    "assets/images/logo.png",
                    height: 130,
                  ),


                  const SizedBox(height: 30),


                  const Text(

                    "Gestion des Notes",

                    style: TextStyle(

                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,

                    ),

                  ),


                  const SizedBox(height: 40),


                  Container(

                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(

                      color: Colors.white,

                      borderRadius: BorderRadius.circular(20),

                      boxShadow: [

                        BoxShadow(

                          color: Colors.black26,

                          blurRadius: 10,

                          offset: Offset(0,5),

                        )

                      ]

                    ),


                    child: Column(

                      children: [


                        TextField(

                          controller: userController,

                          decoration: InputDecoration(

                            prefixIcon: Icon(Icons.person),

                            labelText: "Utilisateur",

                            border: OutlineInputBorder(

                              borderRadius:
                              BorderRadius.circular(15),

                            ),

                          ),

                        ),


                        const SizedBox(height: 20),


                        TextField(

                          controller: passController,

                          obscureText: true,

                          decoration: InputDecoration(

                            prefixIcon: Icon(Icons.lock),

                            labelText: "Mot de passe",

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

                            onPressed: login,


                            style: ElevatedButton.styleFrom(

                              backgroundColor:
                              Color(0xff1565C0),


                              shape: RoundedRectangleBorder(

                                borderRadius:
                                BorderRadius.circular(15),

                              ),

                            ),


                            child: const Text(

                              "Connexion",

                              style: TextStyle(

                                color: Colors.white,

                                fontSize: 18,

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

      ),

    );

  }
}